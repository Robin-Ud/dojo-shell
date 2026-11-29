# Helpers do xeque pro ```setup```, depois dos do motor (arq, bytes, quando, awkr).
gera_estacao() {  # ARQ ANO DIAS SEMENTE → data,tmin,tmax,chuva_mm
  awkr -v ano="$2" -v n="$3" -v s="${4:-1}" 'BEGIN{semente(s); print "data,tmin,tmax,chuva_mm";
    t0=mktime(ano " 01 01 12 00 00");
    for(i=0;i<n;i++){ d=strftime("%Y-%m-%d", t0+i*86400);
      tmin=12+int(rnd()*80)/10; tmax=tmin+8+int(rnd()*100)/10;
      ch=(rnd()<0.35)? int(rnd()*450)/10 : 0;
      printf "%s,%.1f,%.1f,%.1f\n", d,tmin,tmax,ch }}' > "$1"; }
gera_amostras() {  # ARQ N SEMENTE → id,talhao,cultura,aflatoxina_ppb,data
  awkr -v n="$2" -v s="${3:-1}" 'BEGIN{semente(s); print "id,talhao,cultura,aflatoxina_ppb,data";
    split("milho milho milho soja soja feijao sorgo",c," ");
    t0=mktime("2025 03 01 12 00 00");
    for(i=1;i<=n;i++){ cu=c[1+int(rnd()*7)]; t="T" (1+int(rnd()*8));
      a=(cu=="milho")? int(rnd()*450)/10 : int(rnd()*120)/10;
      d=strftime("%Y-%m-%d", t0+int(rnd()*20)*86400);
      printf "A%03d,%s,%s,%.1f,%s\n", i,t,cu,a,d }}' > "$1"; }
gera_gastos() {  # ARQ N SEMENTE → id,morador,categoria,valor,data (as contas da república)
  awkr -v n="$2" -v s="${3:-1}" 'BEGIN{semente(s); print "id,morador,categoria,valor,data";
    split("mercado mercado mercado lanche lanche gas limpeza",c," ");
    split("Ana Bia Caio Duda Edu Fabi Gabi Hugo",m," ");
    t0=mktime("2025 03 01 12 00 00");
    for(i=1;i<=n;i++){ ca=c[1+int(rnd()*7)]; mo=m[1+int(rnd()*8)];
      v=(ca=="mercado")? int(rnd()*450)/10 : int(rnd()*120)/10;
      d=strftime("%Y-%m-%d", t0+int(rnd()*20)*86400);
      printf "G%03d,%s,%s,%.1f,%s\n", i,mo,ca,v,d }}' > "$1"; }
# trilha latex: o .tex do objetivo vem pelo stdin e vira objetivo.pdf na arena. Compila
# numa pasta fora dela, pra o fonte do objetivo (que é a resposta) não ficar à vista.
alvo() {
  local d; d=$(mktemp -d)
  cat > "$d/objetivo.tex"
  (cd "$d" && latexmk -pdf -interaction=nonstopmode -halt-on-error objetivo.tex >/dev/null 2>&1) \
    || { grep -m1 -A2 '^!' "$d/objetivo.log" >&2; rm -rf "$d"; return 1; }
  cp "$d/objetivo.pdf" .; rm -rf "$d"; }
