"""shell — a cultura do shell e da máquina por dentro, rodada com `dojo shell`. Puro Python, zero deps.

Cada desafio monta uma arena descartável em /tmp e abre um bash DE VERDADE lá
dentro. Você resolve com comandos reais e digita `pronto` (ou `responder X`).

O motor (arena, check, dicas, Elo, fichas, trilhas, menu) é o dojo (o dojo.sh já o põe
no PYTHONPATH), num repo à parte; aqui fica a cultura do shell: o PATH por etapa da trilha nativa, o mapa do sistema e os
ganchos. Os helpers de bash da cultura moram em setup.sh e rc.sh.
"""
import os
import shutil
import sys

DATA_DIR = os.path.dirname(os.path.abspath(__file__))

import dojo  # noqa: E402
from dojo import *  # noqa: E402,F401,F403  (os testes usam shell.read_hist, shell.novo_rating…)
from dojo import arena as _arena, cli  # noqa: E402

BUSYBOX = shutil.which('busybox')


# --- trilha nativa: o PATH da etapa ---

def _eh_nixos() -> bool:
    return os.path.exists('/etc/NIXOS') or os.path.isdir('/run/current-system/sw')

def msg_busybox() -> str:
    """Mensagem de busybox ausente, com o caminho de instalação do ambiente detectado."""
    cab = 'a trilha precisa do busybox e ele não está no PATH.\n'
    if _eh_nixos():
        return cab + (
            '  NixOS: adicione `pkgs.busybox` em environment.systemPackages\n'
            '         (/etc/nixos/configuration.nix) e rode: sudo nixos-rebuild switch\n'
            '  sem rebuild, só desta vez: nix-shell -p busybox --run dojo')
    cmds = {
        'apt': 'sudo apt install busybox',
        'dnf': 'sudo dnf install busybox',
        'pacman': 'sudo pacman -S busybox',
        'zypper': 'sudo zypper install busybox',
        'apk': 'sudo apk add busybox',
        'nix': 'nix profile install nixpkgs#busybox',
    }
    achados = [cmds[g] for g in cmds if shutil.which(g)]
    if not achados:
        return cab + '  instale o pacote `busybox` com o gerenciador da sua distro.'
    return cab + '  instale com: ' + '\n          ou: '.join(achados)

def montar_bin(bindir: str, cmds: list[str], camada: str) -> None:
    """O PATH da trilha: um link por comando desbloqueado. Camada busybox → tudo
    aponta pro busybox (ele vê pelo nome com que foi chamado); gnu → o programa do
    sistema, nunca o que está em ~/.local ou ~/.cargo."""
    if camada == 'busybox' and not BUSYBOX:
        raise RuntimeError(msg_busybox())
    os.makedirs(bindir)
    for c in cmds:
        alvo = BUSYBOX if camada == 'busybox' else shutil.which(c, path='/usr/bin:/bin:/usr/sbin:/sbin')
        if alvo:
            os.symlink(alvo, os.path.join(bindir, c))

def cmds_ate(cfg: dict, n: int) -> list[str]:
    """O PATH da etapa n: tudo que as etapas 1..n desbloquearam."""
    return cfg['sempre'] + [c for e in cfg['trilha'][:n] for c in e['cmds']]

def path_da_etapa(cfg: dict, fichas: list[dict], n: int) -> dict:
    return {'cmds': cmds_ate(cfg, n), 'camada': cfg['trilha'][n - 1]['camada'],
            'fichas': fichas_ate(fichas, n)}

def env_arena(arena: str, ctl: str, inicio: str, trilha: bool = False, sistema: bool = False) -> dict:
    """A assinatura antiga da cultura, por cima da do motor (bin, trava, trilha)."""
    return _arena.env_arena(arena, ctl, inicio, trilha, sistema,
                            'sistema' if sistema else 'nativo' if trilha else None)


# --- mapa do sistema ---

def tela_mapa(fichas_s: list[dict], sistema: list[dict], cfg: dict) -> None:
    """A árvore desde o /, montada das fichas de pasta: cada linha com o resumo.
    • = ainda não lida; apagada = de etapa que você ainda não abriu."""
    n = etapa_atual(read_hist(), sistema, cfg, 'sistema')
    lidas = fichas_lidas()
    def partes(nome):
        return [p for p in nome.split('/') if p]
    def chave(f):
        return (f['nome'].startswith('~'), partes(f['nome']))
    def linha(f, rotulo, fundo):
        marca = ' ' if f['nome'] in lidas else '•'
        if f['etapa'] > n:
            return f"{'  ' * fundo}{C['d']}{marca} {rotulo:<{24 - 2 * fundo}} etapa {f['etapa']} · {f['resumo']}{C['0']}"
        return f"{'  ' * fundo}{C['b']}{marca}{C['0']} {C['cy']}{rotulo:<{24 - 2 * fundo}}{C['0']} {f['resumo']}"
    pastas = sorted((f for f in fichas_s if f['nome'][0] in '/~'), key=chave)
    nomes = {f['nome'] for f in pastas}
    def caminho(p, casa):
        return '/'.join(p) if casa else '/' + '/'.join(p)
    out = [f"{C['b']}{atual().icone} mapa do sistema{C['0']}  {C['d']}você está na etapa {n} da trilha sistema{C['0']}\n"]
    for f in pastas:
        p, casa = partes(f['nome']), f['nome'].startswith('~')
        acima = [caminho(p[:i], casa) for i in range(1 if casa else 0, len(p))]
        fundo = sum(a in nomes for a in acima)  # recua sob as pastas-mãe que têm ficha
        perto = bool(acima) and acima[-1] in nomes
        out.append(linha(f, p[-1] if perto else f['nome'], fundo))
    conceitos = [f for f in fichas_s if f['nome'][0] not in '/~']
    if conceitos:
        out.append(f"\n{C['b']}conceitos{C['0']}")
        out += [linha(f, f['nome'], 0) for f in sorted(conceitos, key=lambda f: f['etapa'])]
    out.append(f"\n{C['d']}• = ainda não lida · {atual().comando} ficha /etc abre uma · na arena: ficha /etc{C['0']}")
    paginar('\n'.join(out))


class Shell(dojo.Ganchos):
    def path(self, cfg, fichas, n, t):
        return path_da_etapa(cfg, fichas, n) if t == 'nativo' else None

    def montar_bin(self, bindir, path):
        montar_bin(bindir, path['cmds'], path['camada'])

    def anuncio(self, t, n, e, cfg):
        if t != 'nativo':
            return None
        novos = e['cmds'] + (cfg['sempre'] if n == 1 else [])
        titulo = 'seu PATH começa com' if n == 1 else 'PATH ganhou'
        return (f"{C['b']}{C['y']}🔓 etapa {n} · {e['nome']}{C['0']}  {C['d']}({e['camada']}){C['0']}  "
                f"{titulo}: {C['cy']}{' '.join(novos)}{C['0']}\n")

    def linha_stats(self, t, n, cfg):
        return f"  {C['d']}PATH: {' '.join(cmds_ate(cfg, n))}{C['0']}" if t == 'nativo' else None

    def pos_acerto(self, it, modo, tentativa):
        # na trilha sistema, escrever o mecanismo é o que fixa (o tutor lê no tentativas.jsonl)
        if categoria(modo) == 'sistema' and sys.stdin.isatty():
            try:
                tentativa['aprendi'] = input(f"\n{C['m']}em uma linha: o que estava por trás disso?{C['0']} "
                                             f"{C['d']}(Enter pula){C['0']} ").strip()
            except EOFError:
                pass

    def comando(self, cmd, arg, ctx):
        if cmd != 'mapa':
            return False
        s = ctx['trilhas']['sistema']
        tela_mapa(s['fichas'], s['itens'], ctx['cfg'])
        return True

    def uso_extra(self):
        return ['mapa']


ativar(Cultura(DATA_DIR, Shell()))
SETUP_PRELUDE = _arena.setup_prelude()   # o do motor + setup.sh (o teste usa pro sorteio portátil)
CHECK_PRELUDE = _arena.check_prelude()

if __name__ == '__main__':
    cli.rodar(dojo.atual())
