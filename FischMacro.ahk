; ============================================================
;  FischMacro - macro do Alex pro Fisch (feito com o Claude)
;  PASSO 1: base -> teclas, janela do Roblox e status na tela
;  PASSO 2: visao -> o macro "enxerga" barra, peixe e caixa do parry
;  PASSO 2.1: brilho mais confiavel, ignora "caixa falsa", mede a velocidade
;  PASSO 3: lanca a vara, faz o shake e sabe quando o minigame comeca/acaba
;  PASSO 4: o macro controla a barra sozinho pra ficar em cima do peixe
;           (ideia de "prever onde a barra vai parar" e a mesma usada em macros
;           como o IRUS, do AsphaltCake; o codigo aqui foi escrito do zero)
;  PASSO 5: parry da Oppressor + gravador de dados pra ajustar a barra
;  PASSO 5.1: barra mais firme (janela deslizante + previsao com o atraso do jogo)
;  PASSO 5.2: "fotos de flagrante" depois de cada parry (pra descobrir o 2o parry)
;  PASSO 5.3: nao confunde lugar escuro com minigame (checa as divisorias do trilho)
;  PASSO 6: 2o parry -> acompanha a bola que volta quicando e rebate de novo
;  PASSO 6.1: 2o parry pelo relogio (conta a partir do 1o parry) + ignora coisa parada
;  PASSO 6.2: 2o parry pela DESCIDA da bola (cada peixe tem um tempo de voo) + nao
;             "termina" o minigame no meio do PARRY!/MISS
;  PASSO 7: painel (janela no estilo do DeepFish): escolhe a vara, a tecla especial e
;           as opcoes; tudo fica salvo no FischMacro.ini
;  PASSO 8: Black Fairy -> acha a barra pelas cordas da guitarra, segue a espada e acerta
;           o Soul Judgement (a faixa do cutelo chegando na estrela)
;  PASSO 8.1: o status do canto so aparece com o macro ligado; Soul Judgement olha a
;             lamina 20px mais pra esquerda (a faixa tambem vem desse lado)
;  PASSO 9: "Iniciar" abre o painelzinho do canto (F1 comeca/para de verdade), confere a
;           vara antes de comecar (slot de troca -> slot da vara) e mostra as estatisticas
;  PASSO 9.1: Black Fairy em lugar claro (Atlantis): a espada e procurada colada embaixo da
;             barra (mais pra baixo o fundo claro aparece entre as folhas e enganava o macro)
;             e o cutelo do Soul Judgement precisa ter a borda escura em volta da plaquinha
;  PASSO 9.2: 2o parry da Oppressor: a hora do contato vem de uma "tabela" da descida
;             (medida nas fotos: a bola desce sempre igual) e aperta 45ms ANTES de encostar
;  PASSO 10: extras -> avisos e resumo no Discord, timer pra parar sozinho e o vigia
;            anti-trava (sem peixe: confere a vara, avisa e, se nao resolver, para)
;  PASSO 11: o macro OLHA a hotbar (moldura branca = item na mao) antes de cada lancamento e
;            so puxa a vara se ela nao ta na mao; diario do que ele fez; painel com abas
;  PASSO 11.1: confere se o jogo PEGOU o clique do lancamento (enquanto o clique ta segurado o
;              Fisch esconde a moldura da hotbar); se nao pegou, tenta de novo; espera a vara
;              terminar de ser puxada antes de lancar; se outro item for pra mao, arruma
;  PASSO 11.2: 4 jeitos de clicar (o Roblox pode ignorar um e aceitar outro) e o diario anota
;              qual janela ta embaixo do mouse na hora do clique (pra achar quem "rouba" o clique)
;  PASSO 12: totens -> le o canto de baixo a direita (sol/lua e a aurora verde): de dia usa o
;            Sundial (vira noite), de noite sem aurora usa a Aurora; slot vazio = acabou
;  PASSO 12.1: acha o "Level" de baixo pra cima, anota cada leitura do canto no diario e,
;              depois do Sundial, olha o canto de 5 em 5s (pra usar a Aurora assim que anoitecer)
;  PASSO 14: atualizacao automatica -> quando abre, confere no GitHub do Alex se tem versao nova;
;            se tiver, aparece o botao verde "Atualizar" (pergunta antes, guarda a versao antiga)
;  PASSO 13.1: avisa quando o Roblox NAO ta em tela cheia (ex.: 1568x1080 em vez de 1920x1080):
;              o minigame do Fisch muda de tamanho e o macro deixa de enxergar ele
;  PASSO 13: visual novo -> painel escuro com cartoes, chaves de liga/desliga e botoezinhos
;            de escolha (no lugar das caixinhas e listas); painelzinho do canto virou uma
;            caixinha escura de cantos redondos com o estado colorido (verde/amarelo/cinza)
;  PASSO 12.2: se perder a hotbar de vista, nao desiste pra sempre (volta a olhar no proximo
;              peixe); totens continuam mesmo sem ver a hotbar; confere no canto se o totem
;              fez efeito (2 vezes sem efeito = acabou); procura a moldura numa faixa maior
;  Calibrado pro minigame da Oppressor em tela 1920x1080.
;  Precisa do AutoHotkey v1.1 (o mesmo que roda o DeepFish)
; ============================================================

#NoEnv                       ; nao procura variaveis do Windows (mais rapido, evita bug)
#SingleInstance Force        ; se abrir de novo, fecha o antigo e abre o novo
SetBatchLines, -1            ; roda o script na velocidade maxima, sem pausinhas
SetKeyDelay, -1              ; sem atraso entre teclas enviadas
SetMouseDelay, -1            ; sem atraso entre cliques enviados
CoordMode, ToolTip, Screen   ; posicao do texto de status = posicao na tela inteira
CoordMode, Mouse, Screen     ; posicao do mouse = posicao na tela inteira

DllCall("Winmm\timeBeginPeriod", "UInt", 1)   ; deixa o Sleep preciso (1ms em vez de ~15ms)
OnExit("AoFechar")                            ; ao fechar: solta teclas e desfaz o ajuste acima

; ---------------- CONFIGURACOES (pode mudar aqui) ----------------
TeclaLigar      := "F1"   ; liga/desliga o macro
TeclaRecarregar := "F2"   ; recarrega o script (use depois de editar o arquivo)
TeclaFechar     := "F3"   ; fecha o macro de vez (botao de panico)
TeclaMarcas     := "F4"   ; mostra/esconde os marcadores coloridos (so servem pra conferir)
TeclaPainel     := "F5"   ; para o macro e volta pro painel principal

; ---------------- CALIBRACAO DO MINIGAME (medido no seu video, tela 1920x1080) ----------------
; Tudo aqui e em pixels de uma tela 1920x1080. Se a tela for outra, o macro converte sozinho.
LinhaBrilho1 := 907   ; 2 linhas onde a caixa do parry fica quase branca quando "acende"
LinhaBrilho2 := 910   ;   (olhar 2 linhas evita confundir com a barra cinza embaixo da caixa)
LinhaBarra  := 918    ; linha que corta o trilho: preto = trilho, cinza/verde = barra, claro = peixe
FaixaE      := 540    ; comeco da faixa que o macro "fotografa"
FaixaD      := 1400   ; fim da faixa (passa do trilho pra pegar a caixa inteira)
TrilhoE1080 := 566    ; onde o trilho comeca
TrilhoD1080 := 1350   ; onde o trilho termina (a barra encosta ate 1348 no seu video)
; posicoes das divisorias fixas do trilho (o "braco da guitarra"); parecem o peixe, entao ignoramos
Divisorias1080 := [562, 570, 640, 705, 786, 874, 980, 1106, 1246]
BrilhoMinimo := 170   ; claridade (0 a 255) pra um pixel contar como "aceso"
FracaoAcesa  := 0.6   ; 60% dos pixels de dentro da caixa acesos = caixa acesa (no video: 0% vs 90%+)

; ---------------- LANCAR E SHAKE (passo 3) ----------------
TempoLancar    := 1000    ; quanto tempo (ms) segura o clique pra lancar a vara
EsperaBoia     := 300     ; espera a boia cair antes de comecar o shake (ms)
IntervaloShake := 50      ; de quanto em quanto tempo aperta Enter pro shake (ms)
TempoMaxEspera := 30000   ; se nada morder em 30s, lanca de novo (ms)
EsperaDepois   := 1500    ; depois do minigame, espera a animacao do peixe antes de lancar (ms)
; nos seus videos o minigame aparece "firme" e some por ate 0,23s no meio dos efeitos do parry:
TempoAparecer  := 100     ; minigame precisa ficar na tela isso tudo pra contar que comecou (ms)
TempoSumir     := 600     ; e precisa sumir isso tudo pra contar que acabou (ms)
TempoSumirParry := 2000   ; logo depois de um parry os efeitos (PARRY!/MISS) escondem o minigame
                          ; por mais tempo (no seu teste da Scylla: mais de 0,6s), entao espera mais
MaxMinigame    := 120000  ; seguranca: se um "minigame" passar de 2 min, considera que acabou (ms)

; ---------------- CONTROLE DA BARRA (passo 4) -- os 2 numeros pra ajustar ----------------
; O macro "imagina" a barra no futuro: lembra dos cliques que ja mandou (o jogo demora
; um pouco pra reagir) e calcula onde ela vai PARAR se frear agora. Dois numeros:
; Aceleracao: quao forte a barra acelera/freia (px por segundo, por segundo; medido nos seus dados ~1000-1500)
; Atraso: quanto tempo o jogo demora pra sentir o clique (ms)
;   Barra passa do alvo e fica indo e voltando?   -> AUMENTA o Atraso (90, 110) ou DIMINUI a Aceleracao (900)
;   Barra freia antes e chega devagar no alvo?    -> DIMINUI o Atraso (50) ou AUMENTA a Aceleracao (1500)
Aceleracao := 1200        ; px/s2 (numa tela 1080p)
Atraso     := 70          ; ms
; ZonaMorta: perto disso do alvo ja conta como "em cima". Barra tremendo muito? -> aumenta.
ZonaMorta := 4            ; px (numa tela 1080p)
; ---------------- PARRY DA OPPRESSOR (passo 5) ----------------
UsarParry  := true        ; false = ignora a caixa do parry
TeclaParry := "RButton"   ; tecla especial da vara escolhida (quem troca e o painel, passo 7)

; ---------------- 2o PARRY (passo 6) ----------------
; Depois do 1o parry a bola sobe e volta pra outro ponto do trilho, SEM caixa.
; Cada peixe tem um tempo de voo diferente (Scylla: ~1,57s ate encostar; o peixe do 1o
; teste: ~1,37s). Entao o macro:
;  1) ve pra que lado ela subiu, preve onde cai e leva a barra pra la;
;  2) quando ve ela DESCENDO, calcula quando ela encosta no trilho e aperta um pouco ANTES;
;  3) se nao conseguir ver ela descendo, aperta pelo relogio (plano B).
; Medido nas fotos (passo 9.2): a descida e sempre a mesma animacao. Quando o meio da bola
; passa na altura 620 da tela, faltam ~180ms pra ela encostar na barra; em 760, ~70ms.
; E o parry so pega se apertar ANTES de encostar: nas fotos, apertar 25-50ms antes = PARRY!,
; apertar depois de encostar = MISS.
UsarParry2 := true
DescidaD0 := 180            ; ms que faltam pra encostar quando a bola ta na altura 620...
DescidaK  := 0.79           ; ...e a cada 1px mais baixa, falta isso de ms a menos
AntecedenciaParry2 := 45    ; aperta isso (ms) antes dela encostar (deu certo com 25-50 antes)
TempoVooCurto := 1340       ; plano B: aperta isso (ms) depois do 1o parry se nao viu NADA la em cima
TempoVooLongo := 1500       ; plano B: ...se viu a bola la em cima mas nao deu pra calcular a descida
FatorDesvio := 0.75         ; de lado ela anda menos do que a conta simples diz (medido: 0,7 a 0,8)
EsperaFina := 30            ; faltando menos que isso (ms), espera parado o ms certinho em vez de tirar outra foto
BandaY1 := 600              ; faixa acima do trilho onde o macro procura a bola (de 600 ate 800,
BandaY2 := 800              ;   acima dos "pelos" pretos da guitarra, que comecam em ~820)
BandaPasso := 20            ; olha uma linha a cada 20px
EscuroBola := 0x28          ; a bola e quase preta: os 3 canais ate esse valor
LarguraBola := 55           ; pedaco escuro com pelo menos isso (px) = bola (o gatinho em cima do peixe tem ~45)

; ---------------- BLACK FAIRY (passo 8) ----------------
; Medido no seu video e nos seus prints (tela 1920x1080, skin padrao da Black Fairy).
; A barra da Black Fairy e quase da cor do braco da guitarra, entao o macro acha ela pelas
; CORDAS: no braco elas aparecem (linha clara, vao escuro), dentro da barra nao.
BF_Y0       := 920              ; primeira linha da foto da Black Fairy
BF_Cordas   := [924, 930, 936]  ; 3 cordas do braco (o vao escuro fica 3px abaixo de cada uma)
BF_Vao      := 3
BF_BracoE   := 636              ; onde as cordas comecam...
BF_BracoD   := 1306             ; ...e onde terminam
BF_TrilhoE  := 620              ; ate onde a barra vai (ela passa um pouco das cordas)
BF_TrilhoD  := 1345
BF_LinhaPeixe := 946            ; colado embaixo da barra: a ponta da espada (o peixe) e clara
                                ; (mais pra baixo, em lugar claro tipo Atlantis, o fundo aparece
                                ;  entre as folhas da guitarra e parece a espada)
; Soul Judgement: o cutelo com o "F" em cima do personagem. Uma faixa escura escorrega do
; cabo ate o 3o furo (a estrela) e o macro aperta a tecla especial quando ela chega la.
UsarSJ := true
SJ_X0 := 875, SJ_X1 := 1065     ; pedaco da tela que o macro fotografa (lamina + plaquinha do F)
SJ_Y0 := 586, SJ_Y1 := 726
SJ_PlacaY := 724, SJ_PlacaE := 927, SJ_PlacaD := 996   ; plaquinha branca do "F"
SJ_Linhas := [588, 592, 596]    ; linhas da lamina (acima dos furos) onde a faixa aparece escura
SJ_E := 880, SJ_D := 1060       ; parte clara da lamina (antes dela e no cabo a faixa nao aparece)
SJ_Alvo := 958                  ; meio da estrela (3o furo)
SJ_Antecedencia := 20           ; aperta isso (ms) antes da faixa chegar na estrela
                                ;   (acertou mas "fora do centro"? muda de 10 em 10 e testa)

; ---------------- GRAVADOR (pra eu ajustar o controle com os SEUS dados) ----------------
; Grava, a cada foto do minigame: posicao da barra, do peixe, se tava segurando o clique...
; O arquivo FischMacro_log5.csv aparece na mesma pasta do script. Pode apagar quando quiser.
GravarLog := true

; ---------------- FOTOS DE FLAGRANTE (passo 5.2, ajustado no 6.2) ----------------
; Pra eu conferir o 2o parry: depois do 1o parry, o macro fotografa a area do minigame
; (com o ceu, onde a bola desce) so no pedaco em que o 2o parry acontece, e salva na
; pasta FischMacro_flagrantes (arquivos .bmp, abrem em qualquer visualizador de imagem).
GravarFlagrantes := false  ; (o 2o parry ja ta certo; liga no painel se eu pedir fotos)
FlagranteDe  := 1000       ; comeca a fotografar 1s depois do 1o parry...
FlagranteAte := 1900       ; ...e para 1,9s depois (o 2o parry e o PARRY!/MISS ficam no meio)
FlagranteIntervalo := 25   ; uma foto a cada 25ms (~40 por segundo)
FlagranteMax := 3          ; no maximo 3 flagrantes por vez que abrir o macro (cada um ~60 MB)

; ---------------- PAINEL (passo 7) ----------------
; A janela do macro. O que voce escolhe nela fica salvo no FischMacro.ini (mesma pasta);
; os valores daqui de cima so valem na primeira vez (ou se apagar o .ini).
ArquivoIni := A_ScriptDir "\FischMacro.ini"
Vara := "Oppressor"                     ; vara escolhida
ListaVaras := "Oppressor|Black Fairy"   ; varas que aparecem no painel
VarasProntas := "Oppressor|Black Fairy" ; varas que o macro ja sabe jogar
TeclaPadrao := {"Oppressor": "RButton", "Black Fairy": "f"}   ; tecla especial de cada vara (padrao)
TeclaDaVara := {}                       ; a tecla de cada vara (vem do .ini)
ListaTeclas := "Clique direito|F|E|Q|R|T|G|Z|X|C|V|Shift"
; Conferir a vara (passo 11): antes de cada lancamento olha a hotbar; se a vara nao ta na
; mao, puxa ela. (apertar o slot da vara com ela ja na mao GUARDA a vara, por isso olha antes)
ConferirVara := true
SlotVara  := "1"                         ; numero da vara na hotbar
SlotTroca := "2"                         ; outro item qualquer da hotbar
Armado := false                          ; painelzinho do canto ligado? (clicou em Iniciar)
SessaoMs := 0                            ; tempo rodando nessa sessao (sem contar parado)
RodandoDesde := 0                        ; quando (A_TickCount) comecou a rodar agora (0 = parado)

ToqueSemClique := 1500    ; se ficar 1,5s sem clicar, da um toque (o minigame da Oppressor
                          ; comeca com "Click & Hold Anywhere!" e pode esperar um clique)

; ---------------- EXTRAS (passo 10) ----------------
; Tudo isso tambem da pra mudar no painel (fica salvo no FischMacro.ini).
DiscordURL := ""          ; link do webhook do canal do Discord (cola no painel)
DiscordAvisos := true     ; avisa quando o macro liga/para, trava ou o Roblox fecha
ResumoMin := 0            ; manda um resumo da sessao a cada X minutos (0 = nao manda)
TimerMin := 0             ; para sozinho depois de X minutos rodando (0 = nunca)
UsarVigia := true         ; vigia anti-trava (conta os lancamentos seguidos sem peixe):
VigiaConferir := 3        ;   a cada 3 sem peixe -> confere a vara (slot de troca e depois o da vara)
VigiaAvisar := 6          ;   6 sem peixe (~3 min) -> avisa no Discord
VigiaParar := 20          ;   20 sem peixe (~10 min) -> para o macro e avisa (algo ta errado no jogo)

; ---------------- ATUALIZACAO AUTOMATICA (passo 14) ----------------
VersaoMacro := "14"       ; nome da versao (aparece no painel)
BuildMacro := 14          ; numero da versao: so cresce. O macro compara com o do versao.txt no GitHub
UpdateBase := "https://raw.githubusercontent.com/aleeexkk/FischMacro/main/"   ; onde ficam FischMacro.ahk e versao.txt
ProcurarUpdate := true    ; procura versao nova quando o macro abre (da pra desligar na aba Ajuda)
UpdReq := "", UpdNovo := 0, UpdVersao := "", UpdNovidades := "", UpdAvisarNada := false, UpdComeco := 0

; ---------------- TOTENS (passo 12) ----------------
; Tambem da pra mudar na aba Totens do painel (fica salvo no FischMacro.ini).
UsarSundial := false      ; Sundial: se for dia, usa (vira noite) -> fica sempre de noite
SlotSundial := "8"        ; slot do Sundial na hotbar
UsarAurora := false       ; Aurora: de noite e sem aurora no ceu, usa uma
SlotAurora := "7"         ; slot da Aurora na hotbar
TotemIntervalo := 10000   ; olha o canto (sol/lua/aurora) no maximo a cada 10s, entre um peixe e outro
SundialEspera := 70000    ; depois de usar o Sundial, espera 70s pra poder usar de novo (o jogo pede 1 min)
AuroraEspera := 120000    ; depois de usar a Aurora, espera 2 min antes de pensar em usar outra
HudCam := "", HudCamTam := "", HudHora := "", HudAurora := "", HudInfo := ""
TotemOlhadoT := 0, SundialUsadoT := -999999, AuroraUsadoT := -999999
SundialAcabou := false, AuroraAcabou := false, TotensUsados := 0
SundialConferir := false, AuroraConferir := false   ; falta conferir se o ultimo totem fez efeito
SundialSemEfeito := 0, AuroraSemEfeito := 0         ; vezes seguidas que o totem nao fez efeito

; ---------------- VARA NA MAO (passo 11) ----------------
; O item que ta na mao fica com uma moldura branca na hotbar (na sua tela: x 650-717, y 1010-1077).
HB_Y0 := 950              ; faixa de baixo da tela que o macro fotografa (linhas, tela 1080p)
HB_Y1 := 1080
HB_TopoMin := 960         ; onde procurar a linha de cima da moldura (na sua tela: 1010)
HB_TopoMax := 1024
HotbarCam := ""           ; "camera" da hotbar (preparada no Calibrar)
VaraX := -1               ; onde (x na tela) fica o slot da vara - aprende sozinho (-1 = nao sabe)
TrocaVazia := false       ; o slot de troca ta vazio? (descobre sozinho)
VaraVista := ""           ; a ultima conferencia viu a vara na mao?
VaraCega := 0             ; quantas vezes nao conseguiu ver a hotbar
CegaSeguidas := 0         ; quantas conferencias seguidas sem ver a hotbar
HotbarDesistiu := false   ; nao consegue ver a hotbar nessa rodada: volta pro jeito antigo
ArquivoDiario := A_ScriptDir "\FischMacro_diario.txt"   ; diario do que o macro fez
Abas := {}                ; controles de cada aba do painel
LancarJeito := 1          ; jeito de clicar pra lancar (1 a 4, veja o Lancar) - troca se falhar
LancarDiag := ""          ; o que tinha embaixo do mouse no ultimo lancamento (pro diario)
TelaCheia := true, TelaAviso := ""   ; PASSO 13.1: o Roblox ta em tela cheia (16:9)?
LancarFalhas := 0         ; lancamentos seguidos que o jogo nao pegou
UltimaOlhadaHB := 0       ; ultima vez que olhou a hotbar durante a espera
AbaAtual := "Vara"        ; aba aberta no painel

; ---------------- ESTADO DO MACRO ----------------
SemPeixeSeguidos := 0     ; lancamentos seguidos que acabaram sem peixe (vigia)
UltimoResumoT := 0        ; quando mandou o ultimo resumo pro Discord
MotivoParada := ""        ; por que o macro parou sozinho ("timer" ou "vigia")
PausadoDesde := 0         ; desde quando ta pausado (Roblox fora de foco)
AvisouPausa := false      ; ja avisou no Discord dessa pausa?
DiscordPendentes := []    ; mensagens indo pro Discord (guarda pra nao cancelar no meio)
Rodando  := false   ; o macro ta ligado?
Pausado  := false   ; ta ligado, mas esperando voce voltar pro Roblox?
RobloxID := 0       ; "RG" da janela do Roblox (o Windows da um numero pra cada janela)

; ---------------- O QUE O MACRO ENXERGA (atualiza toda hora) ----------------
MinigameOn := false   ; o minigame ta na tela?
BarraE := -1          ; ponta esquerda da barra (em pixels dentro da faixa fotografada)
BarraD := -1          ; ponta direita da barra
BarraLarg := 0        ; largura da barra
LargAnel := []        ; ultimas larguras "limpas" medidas (a mediana delas = largura de verdade)
PeixeX := -1          ; posicao do peixe (a "espada")
PeixePerdido := 0     ; quantas fotos seguidas sem achar o peixe
CaixaE := -1          ; ponta esquerda da caixa do parry (-1 = nao tem caixa)
CaixaD := -1          ; ponta direita da caixa
CaixaAcesa := false   ; a caixa ta brilhando? (= hora do parry)
Acesa1 := 0           ; % de pixels acesos na 1a linha do brilho (so pra mostrar no status)
Acesa2 := 0           ; % na 2a linha
MostrarMarcas := true ; mostrar os marcadores coloridos? (F4 liga/desliga)
TFoto := 0, TVer := 0, TMarca := 0   ; quanto tempo (ms) cada parte leva, em media

; ---------------- ETAPAS (passo 3) ----------------
; O macro sempre ta em UMA etapa: INICIO -> LANCAR -> ESPERAR -> MINIGAME -> DEPOIS -> LANCAR...
Etapa := "INICIO"     ; etapa atual
EtapaT := 0           ; quando (A_TickCount) entrou nessa etapa
VistoDesde := 0       ; desde quando o minigame ta na tela (0 = nao ta)
SumiuDesde := 0       ; desde quando o minigame sumiu (0 = ta na tela)
UltimoEnter := 0      ; quando apertou Enter pela ultima vez (shake)
Lancamentos := 0      ; quantas vezes lancou a vara
Minigames := 0        ; quantos minigames terminaram

; ---------------- CONTROLE (passo 4) ----------------
Segurando := false    ; o macro ta segurando o clique agora?
UltimoClique := 0     ; ultima vez (A_TickCount) que segurou o clique
Hist := []            ; ultimas posicoes da barra [hora, centro] (pra calcular a velocidade)
Cliques := []         ; cliques que o macro mandou [hora, segurando?] (pra prever a barra)
CaixaVistaN := 0      ; quantas fotos seguidas a caixa apareceu
UltimaCaixaC := 0     ; centro da ultima caixa vista
UltimaCaixaT := 0     ; quando a caixa foi vista pela ultima vez (0 = nenhuma)
VelBarra := 0         ; velocidade da barra, em pixels por segundo (+ = direita, - = esquerda)
FramesMg := 0         ; fotos tiradas nesse minigame
FramesDentro := 0     ; fotos em que o peixe tava dentro da barra
UltimoDentro := 0     ; % do ultimo minigame com o peixe dentro da barra (nota do controle)

; ---------------- PARRY E GRAVADOR (passo 5) ----------------
ParryFeito := false   ; ja apertou o parry pra caixa atual? (aperta so 1 vez por caixa)
SemCaixaDesde := 0    ; desde quando nao tem caixa na tela (pra liberar o proximo parry)
Parries := 0          ; quantas vezes o macro apertou o parry
Alvo := -1            ; pra onde o macro ta levando a barra (peixe ou caixa)
PrevistaLog := 0      ; onde o macro acha que a barra vai parar (pro gravador)

; ---------------- 2o PARRY (passo 6) ----------------
Ret := ""             ; etapa do retorno: "" (nada) | "SAIDA" | "VOO"
RetT0 := 0            ; hora (Agora) do 1o parry
RetObs := []          ; onde a bola foi vista [hora, x, y]
RetPrevX := -1        ; onde o macro acha que a bola vai cair
RetQuedaT := 0        ; mais ou menos quando ela cai (so pra prever ONDE cai)
DescObs := []         ; a bola descendo [hora, x, y]
DescCs := []          ; cada palpite da hora do contato (1 por linha nova que a bola alcanca)
DescMaxY := 0         ; a linha mais baixa que a bola ja alcancou na descida
RetViuEmCima := false ; viu a bola de novo la em cima depois de subir?
RetContatoT := 0      ; quando ela encosta no trilho, pela conta da descida (0 = ainda nao sabe)
UltimoParryT := 0     ; quando (A_TickCount) apertou o ultimo parry
RetVisto := 0         ; ultima vez que viu a bola
RetAlvoX := -1        ; pra onde levar a barra durante o retorno (-1 = ainda nao sabe)
Parries2 := 0         ; quantos 2os parries o macro apertou
BolaX := -1, BolaY := -1   ; onde ta a bola nessa foto (-1 = nao achou)
Banda := ""           ; "camera" da faixa acima do trilho
Fundo := []           ; o que e escuro "de sempre" na faixa (cenario parado), pra nao confundir com a bola
FundoN := 0           ; contador pra atualizar o fundo de 6 em 6 fotos
LogBuf := ""          ; linhas do gravador esperando pra ir pro arquivo
LogT0 := 0            ; hora em que o minigame comecou (pro tempo do gravador)
LogN := 0             ; numero do minigame no gravador
ArquivoLog := A_ScriptDir "\FischMacro_log5.csv"   ; (versao 5: tem o Soul Judgement)
BF_Larg := []         ; ultimas larguras "limpas" da barra da Black Fairy
BF_PrevE := -1        ; onde a barra da Black Fairy tava (1080p) na foto anterior
SJCam := ""           ; "camera" do Soul Judgement
SJAtivo := false      ; o cutelo ta na tela?
SJFeito := false      ; ja apertou pra esse cutelo?
SJObs := []           ; onde a faixa foi vista [hora, x]
SJX := -1             ; onde ta a faixa nessa foto (1080p, -1 = nao achou)
SJVistoT := 0         ; ultima vez (A_TickCount) que viu o cutelo
SJs := 0              ; quantos Soul Judgements o macro apertou
FlagDe := 0           ; o flagrante atual so fotografa depois disso (ms)
FlagN := 0            ; quantos flagrantes ja gravou
FlagAte := 0          ; ate quando (A_TickCount) continua tirando fotos (0 = nao ta gravando)
FlagT0 := 0           ; quando o flagrante atual comecou (0 = nenhum)
FlagUltima := 0       ; quando tirou a ultima foto
FlagFoto := 0         ; numero da foto dentro do flagrante
FlagPasta := ""       ; pasta do flagrante atual
FlagDC := 0           ; "camera" grande do flagrante
CapDC := 0            ; "camera" do macro (preparada na funcao CapturaIniciar)
MarcaUlt := {}        ; ultima posicao de cada marcador colorido
CaixaVerde := false   ; o marcador da caixa ta verde (brilhando)?

; liga cada tecla ao seu "bloco" de codigo (os nomes com : la embaixo)
Hotkey, %TeclaLigar%, LigarDesligar
Hotkey, %TeclaRecarregar%, Recarregar
Hotkey, %TeclaFechar%, Fechar
Hotkey, %TeclaMarcas%, AlternarMarcas
Hotkey, %TeclaPainel%, VoltarPainel

CarregarConfig()   ; le o FischMacro.ini (o que voce escolheu da ultima vez)
MiniCriar()        ; o painelzinho do canto (escondido ate clicar em Iniciar)
CriarPainel()      ; abre a janela do macro
if (ProcurarUpdate)
    ProcurarAtualizacao(false)   ; PASSO 14: tem versao nova no GitHub? (nao trava o painel)
Status("Pronto! Clica em Iniciar.")
return   ; fim da parte que roda ao abrir; daqui pra baixo so roda quando for chamado


; ============================================================
;  TECLAS
; ============================================================

LigarDesligar:
    if (Rodando) {                       ; tava ligado -> para (o painelzinho continua no canto)
        Rodando := false                 ; o loop principal ve isso e para sozinho
        MarcarParado()
        SoltarTudo()
        Status("Parado. Aperta " TeclaLigar " pra continuar.")
        Avisar("parado (" TeclaLigar "). " TextoSessao())
        Anotar("parou (" TeclaLigar ")")
        return
    }
    if (!InStr("|" VarasProntas "|", "|" Vara "|")) {   ; vara que o macro ainda nao sabe jogar
        Status("A " Vara " ainda nao ta pronta (vem no proximo passo).`nPor enquanto escolhe a Oppressor no painel.")
        return
    }
    if (!AcharRoblox()) {                ; nao achou o Roblox -> nem liga
        Status("Nao achei o Roblox! Abre o jogo e tenta de novo.")
        return
    }
    if (!Armado)
        Armar()                              ; F1 direto do painel: abre o painelzinho e ja comeca
    Rodando := true
    Pausado := false
    RodandoDesde := A_TickCount              ; comeca a contar o tempo da sessao
    SemPeixeSeguidos := 0
    Avisar("ligado - vara " Vara ".")
    WinActivate, ahk_id %RobloxID%           ; traz o Roblox pra frente
    WinWaitActive, ahk_id %RobloxID%, , 2    ; espera ate 2s ele ficar na frente
    SetTimer, LoopPrincipal, -1              ; roda o loop "por fora", pra F1 continuar funcionando
return

Recarregar:
    SoltarTudo()
    Reload            ; fecha e abre o script de novo, ja com as mudancas
return

Fechar:
    ExitApp           ; fecha o macro (o AoFechar solta as teclas)
return

; F5: para (se tiver rodando), some o painelzinho e volta o painel principal.
VoltarPainel:
    if (Rodando) {
        Rodando := false
        MarcarParado()
        SoltarTudo()
        Avisar("parado (" TeclaPainel "). " TextoSessao())
        Anotar("parou (" TeclaPainel ")")
    }
    Armado := false
    Gui, Painel:Show
    Status("Pronto! Clica em Iniciar.")
return

AlternarMarcas:
    MostrarMarcas := !MostrarMarcas   ; inverte: mostrando -> escondido, escondido -> mostrando
    if (!MostrarMarcas)
        EsconderMarcadores()
    CtlMarcas := MostrarMarcas ? 1 : 0          ; liga/desliga a chave no painel tambem
    PintarToggle("Marcas")
    SalvarConfig()
return


; ============================================================
;  LOOP PRINCIPAL (o "motor" do macro)
; ============================================================

LoopPrincipal:
    Calibrar()                 ; calcula onde fica o minigame na SUA tela
    CriarMarcadores()          ; cria os risquinhos coloridos que mostram o que o macro ve
    fpsN := 0, fps := 0, fpsT := A_TickCount, statusT := 0
    FileGetSize, tamDiario, %ArquivoDiario%
    if (tamDiario > 2000000)                     ; diario passou de 2 MB: comeca outro
        FileDelete, %ArquivoDiario%
    WinGet, progRoblox, ProcessName, ahk_id %RobloxID%
    Anotar("=== ligou - vara " Vara ", tela " TelaTxt ", macro como administrador: " (A_IsAdmin ? "sim" : "nao") ", Roblox: " progRoblox " ===")
    if (!TelaCheia) {                            ; PASSO 13.1: janela do Roblox estreita/achatada
        Anotar("AVISO: o Roblox nao ta em tela cheia (" TelaTxt ") - o macro pode nao enxergar o minigame")
        Avisar("AVISO: o Roblox nao ta em tela cheia (" TelaTxt "). Aperta F11 no Roblox, senao o macro nao enxerga o minigame.")
    }
    ; PASSO 11: confere a vara OLHANDO a hotbar (so se nao tiver um minigame rolando agora)
    VaraX := -1                                  ; reaprende onde fica o slot da vara
    CegaSeguidas := 0, HotbarDesistiu := false
    LancarFalhas := 0
    SundialAcabou := false, AuroraAcabou := false, TotemOlhadoT := 0   ; PASSO 12
    SundialConferir := false, AuroraConferir := false, SundialSemEfeito := 0, AuroraSemEfeito := 0
    if (ConferirVara) {
        Capturar()
        if (Vara = "Black Fairy")
            VerBF()
        else
            Ver()
        if (!MinigameOn)
            GarantirVara()
    }
    MudarEtapa("INICIO")
    VistoDesde := 0, SumiuDesde := 0
    UltimoResumoT := A_TickCount                 ; o 1o resumo sai depois de ResumoMin minutos
    MotivoParada := ""

    while (Rodando) {
        if (!WinExist("ahk_id " RobloxID)) {     ; o Roblox fechou ou crashou -> para tudo
            Rodando := false
            MarcarParado()
            Status("O Roblox fechou. Macro parado.")
            Anotar("o Roblox fechou - parei")
            Avisar("ATENCAO: o Roblox fechou! Macro parado. " TextoSessao())
            break
        }
        if (!WinActive("ahk_id " RobloxID)) {    ; voce clicou em outra janela -> espera voltar
            if (!Pausado) {                      ; acabou de sair do Roblox?
                SoltarTudo()                     ; solta tudo UMA vez (se repetisse, atrapalharia
                Pausado := true                  ; voce arrastando coisa no Discord, por exemplo)
                EsconderMarcadores()
                PausadoDesde := A_TickCount, AvisouPausa := false
                Anotar("pausado: o Roblox saiu da frente")
            }
            if (!AvisouPausa && A_TickCount - PausadoDesde > 120000) {   ; pausado ha 2 min
                AvisouPausa := true
                Avisar("ATENCAO: pausado ha 2 min (o Roblox saiu da frente). Volto sozinho quando ele voltar.")
            }
            Status("Pausado: volta pra janela do Roblox")
            Sleep, 300
            continue                             ; pula pro comeco do loop e confere de novo
        }
        if (Pausado)
            Anotar("voltou pro Roblox - continuando")
        Pausado := false                         ; ta no Roblox -> nao ta mais pausado

        ; ---- PASSO 10: timer (espera o peixe da vez acabar) e resumo no Discord ----
        if (TimerMin && Etapa != "MINIGAME" && A_TickCount - RodandoDesde >= TimerMin * 60000) {
            Rodando := false, MotivoParada := "timer"
            MarcarParado()
            Avisar("parei pelo timer (" TimerMin " min). " TextoSessao())
            Anotar("parei pelo timer (" TimerMin " min)")
            break
        }
        if (ResumoMin && A_TickCount - UltimoResumoT >= ResumoMin * 60000) {
            UltimoResumoT := A_TickCount
            EnviarDiscord("resumo: " TextoSessao())
        }

        ; ---- PASSO 2: so olhar (e cronometrar cada parte) ----
        t0 := Agora()
        Capturar()          ; tira a "foto" da faixa do minigame
        t1 := Agora()
        if (Vara = "Black Fairy")
            VerBF()         ; PASSO 8: a Black Fairy tem outro visual
        else
            Ver()           ; acha barra, peixe e caixa na foto
        t2 := Agora()
        if (MostrarMarcas)
            MostrarVisao()  ; mexe os marcadores coloridos pra voce conferir
        t3 := Agora()
        TFoto  := TFoto  * 0.9 + (t1 - t0) * 0.1   ; media que "esquece" devagar (suaviza o numero)
        TVer   := TVer   * 0.9 + (t2 - t1) * 0.1
        TMarca := TMarca * 0.9 + (t3 - t2) * 0.1

        fpsN++                                   ; conta quantas fotos por segundo o macro tira
        if (A_TickCount - fpsT >= 1000)
            fps := fpsN, fpsN := 0, fpsT := A_TickCount

        ; ---- cronometros: o minigame ta firme na tela? ja sumiu de vez? ----
        if (MinigameOn) {
            SumiuDesde := 0
            if (!VistoDesde)
                VistoDesde := A_TickCount        ; acabou de aparecer: comeca a contar
        } else {
            VistoDesde := 0
            if (!SumiuDesde)
                SumiuDesde := A_TickCount        ; acabou de sumir: comeca a contar
        }
        MinigameFirme  := (VistoDesde && A_TickCount - VistoDesde >= TempoAparecer)
        ; logo depois de um parry (PARRY!/MISS na tela), espera mais antes de achar que acabou
        limiteSumir := (Ret != "" || (UltimoParryT && A_TickCount - UltimoParryT < 2500)) ? TempoSumirParry : TempoSumir
        MinigameAcabou := (SumiuDesde && A_TickCount - SumiuDesde >= limiteSumir)

        ; ---- PASSO 3: etapas (cada volta do loop faz so um pedacinho da etapa atual) ----
        if (Etapa = "INICIO") {
            ; ligou o macro no meio de um minigame? continua nele. Se nao, lanca.
            if (MinigameOn)
                IniciarMinigame()
            else
                MudarEtapa("LANCAR")
        }
        else if (Etapa = "LANCAR") {
            if (ConferirVara)
                GarantirVara()                   ; PASSO 11: a vara ta na mao? (se nao, puxa)
            if (Rodando && ConferirVara)
                CuidarTotens()                   ; PASSO 12: de dia usa o Sundial, de noite a Aurora
            if (!Rodando)                        ; apertou F1 enquanto conferia: nem lanca
                continue
            Status("ETAPA: lancando a vara...")
            pegou := Lancar()                    ; segura o clique e solta (trava o loop ~1s)
            if (pegou != 0) {                    ; PASSO 11.1: o jogo pegou o clique (ou nao deu pra conferir)
                Anotar("lancou (" Lancamentos ", jeito " LancarJeito ")" (pegou = 1 ? " - o jogo pegou o clique" : " - sem conferir") " | " LancarDiag)
                LancarFalhas := 0
                MudarEtapa("ESPERAR")
            } else {                             ; a moldura nao sumiu: o jogo nao sentiu o clique
                LancarFalhas++
                Anotar("lancou (" Lancamentos ", jeito " LancarJeito ") mas o jogo NAO pegou o clique - tentativa " LancarFalhas " | " LancarDiag)
                LancarJeito := Mod(LancarJeito, 4) + 1       ; na proxima tenta o proximo jeito de clicar (1-2-3-4)
                if (LancarFalhas >= 8) {
                    Rodando := false, MotivoParada := "lancar"
                    MarcarParado()
                    Anotar("8 lancamentos seguidos (os 4 jeitos de clicar, 2x cada) sem o jogo pegar o clique - parei")
                    Avisar("PAREI: tentei lancar 8x e o jogo nao pegou o clique. Da uma olhada no PC. " TextoSessao())
                } else if (Mod(LancarFalhas, 4) = 0) {
                    Status("O jogo nao pegou o clique 4x - guardando e puxando a vara...")
                    ReequiparVara()              ; guarda e puxa a vara de novo (com a espera inteira)
                } else {
                    Status("O jogo nao pegou o clique - tentando de novo...")
                    Sleep, 1000                  ; da um tempinho e lanca de novo (continua na etapa LANCAR)
                }
            }
        }
        else if (Etapa = "ESPERAR") {
            if (MinigameFirme)                   ; o peixe mordeu: comecou o minigame
                IniciarMinigame()
            else if (A_TickCount - EtapaT > TempoMaxEspera) {
                Anotar(Round(TempoMaxEspera / 1000) "s sem morder - lanca de novo")
                MudarEtapa("LANCAR")             ; demorou demais: lanca de novo
                if (UsarVigia)
                    Vigia()                      ; PASSO 10: muitos seguidos sem peixe? algo ta errado
            }
            else if (OutroItemNaMao()) {         ; PASSO 11.1: foi outro item pra mao (ex.: a bolsa)
                Anotar("outro item foi pra mao durante a espera - puxo a vara e lanco de novo")
                MudarEtapa("LANCAR")             ; o GarantirVara puxa a vara de volta
            }
            else if (A_TickCount - EtapaT >= EsperaBoia && A_TickCount - UltimoEnter >= IntervaloShake) {
                Send, {Enter}                    ; shake: com a navegacao do Roblox ligada, o Enter
                UltimoEnter := A_TickCount       ; aperta o botao de shake que estiver na tela
            }
        }
        else if (Etapa = "MINIGAME") {
            apertouParry := false
            ; --- PASSO 8: Soul Judgement da Black Fairy (roda mesmo se a barra piscar) ---
            if (Vara = "Black Fairy" && UsarSJ && VerSJ())
                apertouParry := 3
            ; --- PASSO 6: a bola ta voltando? Roda mesmo se os efeitos do parry esconderem
            ;     o minigame por um instante (o relogio do 2o parry nao pode parar) ---
            if (Ret != "" && AcompanharRetorno())
                apertouParry := 2
            if (MinigameOn) {
                ; --- PASSO 5: o projetil vem ai? ---
                if (CaixaE >= 0)
                    SemCaixaDesde := 0
                else if (!SemCaixaDesde)
                    SemCaixaDesde := A_TickCount
                if (SemCaixaDesde && A_TickCount - SemCaixaDesde >= 300)
                    ParryFeito := false          ; caixa sumiu de vez: libera o parry da proxima

                if (CaixaE >= 0) {               ; caixa firme (2 fotos seguidas)? guarda onde ela ta
                    CaixaVistaN++
                    if (CaixaVistaN >= 2)
                        UltimaCaixaC := (CaixaE + CaixaD) / 2, UltimaCaixaT := A_TickCount
                } else
                    CaixaVistaN := 0

                ; caixa vista nos ultimos 0,3s? (nao troca de alvo se a caixa "piscar" numa foto)
                caixaAtiva := (UsarParry && UltimaCaixaT && A_TickCount - UltimaCaixaT < 300)
                if (caixaAtiva && CaixaAcesa && !ParryFeito) {
                    Send, {%TeclaParry%}         ; ACENDEU: aperta o parry (so 1 vez por caixa)
                    ParryFeito := true, apertouParry := 1, Parries++, UltimoParryT := A_TickCount
                    if (GravarFlagrantes && !FlagAte && FlagN < FlagranteMax)
                        ComecarFlagrante("parry", FlagranteDe, FlagranteAte)   ; fotos pra conferir o 2o parry
                    if (UsarParry2)
                        IniciarRetorno()         ; PASSO 6: a bola vai voltar, fica de olho
                }

                ; --- sem bola no ar: de 6 em 6 fotos, aprende o cenario (pra nao confundir com a bola) ---
                if (Ret = "" && ++FundoN >= 6) {
                    FundoN := 0
                    AtualizarFundo()
                }

                ; --- pra onde levar a barra: bola voltando > caixa > peixe ---
                if (Ret != "" && RetAlvoX >= 0)
                    Alvo := RetAlvoX
                else if (caixaAtiva)
                    Alvo := UltimaCaixaC         ; tem caixa: leva a barra pra cima dela
                else
                    Alvo := PeixeX               ; sem nada: segue o peixe (passo 4)

                Controlar(Alvo)
                FramesMg++
                if (PeixeX >= BarraE && PeixeX <= BarraD)
                    FramesDentro++               ; conta quanto tempo o peixe ficou dentro da barra
            } else if (A_TickCount - SumiuDesde > 200)
                SoltarClique()                   ; sumiu da tela faz um tempinho: larga o clique
            if (GravarLog)
                GravarLinha(apertouParry)        ; anota essa foto no gravador
            if (MinigameAcabou || A_TickCount - EtapaT > MaxMinigame) {   ; acabou (ou travou demais)
                SoltarClique()
                Ret := "", RetAlvoX := -1
                UltimoDentro := FramesMg ? Round(FramesDentro * 100 / FramesMg) : 0
                Minigames++
                Anotar("minigame " Minigames " acabou: " Round((A_TickCount - EtapaT) / 1000, 1) "s, peixe dentro da barra " UltimoDentro "%")
                if (GravarLog)
                    SalvarLog()                  ; joga as anotacoes desse minigame no arquivo
                MudarEtapa("DEPOIS")
            }
        }
        else if (Etapa = "DEPOIS") {
            if (A_TickCount - EtapaT >= EsperaDepois)   ; deu tempo da animacao do peixe
                MudarEtapa("LANCAR")
        }

        if (FlagAte)
            TalvezFotoFlagrante()                ; gravando flagrante: tira a foto da vez (em qualquer etapa)

        if (A_TickCount - statusT >= 200) {      ; atualiza o texto 5x por segundo (mais que isso pisca)
            statusT := A_TickCount
            Status(TextoEtapa() "`n" TextoVisao(fps))
        }
        Sleep, 1
    }
    EsconderMarcadores()
    SoltarTudo()   ; saiu do loop -> garante que nada ficou apertado
    if (GravarLog && LogBuf != "")             ; desligou no meio de um minigame: salva o que tinha
        SalvarLog()
    MarcarParado()
    if (!Armado)                               ; parou pelo F5: o painel principal ja voltou
        Status("Pronto! Clica em Iniciar.")
    else if (MotivoParada = "timer")
        Status("Timer: parei depois de " TimerMin " min rodando. " TeclaLigar " comeca de novo.")
    else if (MotivoParada = "lancar")
        Status("Parei: tentei lancar 8x e o jogo nao pegou o clique. Lanca uma vez com a mao pra ver se da.")
    else if (MotivoParada = "vigia")
        Status("Vigia: parei - " SemPeixeSeguidos " lancamentos seguidos sem peixe. Confere o jogo.")
    else if (WinExist("ahk_id " RobloxID))     ; parou pelo F1 (e nao porque o Roblox fechou)
        Status("Parado. Aperta " TeclaLigar " pra continuar.")
return


; ============================================================
;  VISAO (PASSO 2)
; ============================================================

; Converte as medidas de 1920x1080 pra tela de verdade e prepara a "camera".
; O minigame fica no meio, embaixo, e cresce junto com a altura da tela.
Calibrar() {
    global
    local cx, cy, cw, ch, i, f
    ClientRect(RobloxID, cx, cy, cw, ch)           ; area do jogo (sem bordas da janela)
    S := ch / 1080                                  ; escala: 1.0 numa tela 1080p
    CapX := Round(cx + cw / 2 + (FaixaE - 960) * S) ; canto esquerdo da foto, na tela
    CapY := Round(cy + ch - (1080 - LinhaBrilho1) * S)
    CapW := Round((FaixaD - FaixaE + 1) * S)        ; largura da foto
    CapH := Round((LinhaBarra - LinhaBrilho1) * S) + 1   ; altura: da 1a linha do brilho ate a da barra
    LinhaB2 := Round((LinhaBrilho2 - LinhaBrilho1) * S)  ; em que linha da foto fica a 2a linha do brilho
    TrilhoE := Round((TrilhoE1080 - FaixaE) * S)    ; trilho, em pixels dentro da foto
    TrilhoD := Round((TrilhoD1080 - FaixaE) * S)
    if (Vara = "Black Fairy") {                     ; PASSO 8: a Black Fairy olha outras linhas
        CapY := Round(cy + ch - (1080 - BF_Y0) * S)
        CapH := Round((BF_LinhaPeixe - BF_Y0) * S) + 1
        TrilhoE := Round((BF_TrilhoE - FaixaE) * S)
        TrilhoD := Round((BF_TrilhoD - FaixaE) * S)
        BF_LinhaCorda := [], BF_LinhaVao := []      ; onde comeca cada linha dentro da foto
        for i, f in BF_Cordas
            BF_LinhaCorda.Push(Round((f - BF_Y0) * S) * CapW), BF_LinhaVao.Push(Round((f + BF_Vao - BF_Y0) * S) * CapW)
        BF_LinhaPeixeOff := Round((BF_LinhaPeixe - BF_Y0) * S) * CapW
        BF_LinhaPeixe2Off := Round((BF_LinhaPeixe - 1 - BF_Y0) * S) * CapW   ; linha de cima (confirma)
        ; camera do Soul Judgement (o cutelo aparece no meio da tela, em cima do personagem)
        if (IsObject(SJCam))
            ApagarCamera(SJCam)
        SJCam := NovaCamera(Round((SJ_X1 - SJ_X0) * S) + 1, Round((SJ_Y1 - SJ_Y0) * S) + 1)
        SJCam.x := Round(cx + cw / 2 + (SJ_X0 - 960) * S), SJCam.y := Round(cy + ch / 2 + (SJ_Y0 - 540) * S)
    }
    Divisorias := []
    for i, f in Divisorias1080
        Divisorias.Push((f - FaixaE) * S)
    MarcaY := Round(cy + ch - (1080 - 866) * S)     ; altura dos marcadores (acima do trilho)
    TelaTxt := cw "x" ch
    TelaCheia := (Abs(cw / ch - 16 / 9) <= 0.06)       ; PASSO 13.1: tela cheia 16:9 (ex.: 1920x1080)?
    TelaAviso := TelaCheia ? "" : "AVISO: Roblox fora da tela cheia (" TelaTxt ") - aperta F11 no Roblox"
    CapturaIniciar(CapW, CapH)
    ; faixa acima do trilho (2o parry): mesma largura da foto principal, de BandaY1 ate BandaY2
    if (IsObject(Banda))
        ApagarCamera(Banda)
    Banda := NovaCamera(CapW, Round((BandaY2 - BandaY1) * S) + 1)
    Banda.x := CapX, Banda.y := Round(cy + ch - (1080 - BandaY1) * S)
    BandaLinhas := Floor((BandaY2 - BandaY1) / BandaPasso) + 1   ; 11 linhas
    BandaNX := Floor(CapW / 3)                                   ; olha 1 pixel a cada 3
    ; PASSO 11: camera da hotbar (a faixa de baixo da tela, de ponta a ponta)
    if (IsObject(HotbarCam))
        ApagarCamera(HotbarCam)
    HotbarCam := NovaCamera(cw, Round((HB_Y1 - HB_Y0) * S))
    HotbarCam.x := cx, HotbarCam.y := Round(cy + ch - (1080 - HB_Y0) * S)
}

; Prepara um "papel fotografico" na memoria pra receber a foto da tela.
CapturaIniciar(w, h) {
    global CapDC, CapBMP, CapBits, CapOld
    if (CapDC) {                                    ; ja tinha um? apaga o velho antes
        DllCall("SelectObject", "Ptr", CapDC, "Ptr", CapOld)
        DllCall("DeleteObject", "Ptr", CapBMP)
        DllCall("DeleteDC", "Ptr", CapDC)
    }
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    CapDC := DllCall("CreateCompatibleDC", "Ptr", hdcTela, "Ptr")
    VarSetCapacity(bi, 40, 0)                       ; "ficha" da imagem:
    NumPut(40, bi, 0, "UInt")                       ;   tamanho da ficha
    NumPut(w, bi, 4, "Int")                         ;   largura
    NumPut(-h, bi, 8, "Int")                        ;   altura (negativa = linha 0 em cima)
    NumPut(1, bi, 12, "UShort")                     ;   1 plano
    NumPut(32, bi, 14, "UShort")                    ;   32 bits por pixel (azul, verde, vermelho, sobra)
    CapBMP := DllCall("CreateDIBSection", "Ptr", CapDC, "Ptr", &bi, "UInt", 0
        , "Ptr*", CapBits, "Ptr", 0, "UInt", 0, "Ptr")   ; CapBits = endereco dos pixels
    CapOld := DllCall("SelectObject", "Ptr", CapDC, "Ptr", CapBMP, "Ptr")
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
}

; Copia o pedaco da tela pro "papel" (bem mais rapido que ler pixel por pixel da tela).
Capturar() {
    global CapDC, CapX, CapY, CapW, CapH
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    DllCall("gdi32\BitBlt", "Ptr", CapDC, "Int", 0, "Int", 0, "Int", CapW, "Int", CapH
        , "Ptr", hdcTela, "Int", CapX, "Int", CapY, "UInt", 0x00CC0020)   ; 0x00CC0020 = copiar
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
}

; Le a foto e descobre: tem minigame? onde ta a barra, o peixe e a caixa? a caixa ta brilhando?
; Cada pixel da linha da barra vira um de 4 tipos:
;   1 = BRANCO (bracos da caixa do parry)   2 = CLARO (peixe ou divisoria)
;   3 = PRETO (trilho vazio)                4 = MEDIO (a barra, cinza ou verde)
; A barra e achada com uma "janela deslizante": sabendo a largura dela, o macro desliza uma
; janela desse tamanho pelo trilho e fica com a posicao que cobre MAIS pixels de barra.
; Assim, se um risco do golpe, o projetil ou a caixa cortarem a barra no meio, ela nao "pula".
Ver() {
    global
    local x, px, r, g, b, c, linha, gap, runS, lastB, bestS, bestE, blk, wS, wIni, wFim
    local lS, w, cands, fora, melhor, i, fx, j, f, pula, Pre, cntB, n, runW, larg
    local best, bs, pos, sc, prev, sp, bxE, bxD, ok

    linha := (CapH - 1) * CapW          ; onde comeca a linha da barra dentro da foto
    gap := 10 * S                       ; buraco maximo dentro de um pedaco de barra
    runS := -1, lastB := -1, bestS := -1, bestE := -1, blk := 0
    wS := -1, wIni := [], wFim := []    ; comeco e fim de cada pedaco branco (bracos da caixa)
    lS := -1, cands := []
    Pre := [], Pre[0] := 0, cntB := 0   ; Pre[k] = quantos pixels de barra nos k primeiros do trilho

    Loop, % CapW + 1                    ; passa pixel por pixel (+1 pra fechar o ultimo pedaco)
    {
        x := A_Index - 1
        if (x < CapW) {
            px := NumGet(CapBits + (linha + x) * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            if (r >= 0xD0 && g >= 0xD0 && b >= 0xD0)
                c := 1
            else if (r >= 0x78 && b >= 0x88)
                c := 2
            else if (r <= 0x16 && g <= 0x16 && b <= 0x16)
                c := 3
            else
                c := 4
        } else
            c := 3                      ; "pixel extra" no fim: fecha o que tiver aberto

        ; --- pedacos brancos com pelo menos 4px (bracos da caixa do parry) ---
        if (c = 1) {
            if (wS < 0)
                wS := x
        } else if (wS >= 0) {
            if (x - wS >= 4 * S)
                wIni.Push(wS), wFim.Push(x - 1)
            wS := -1
        }

        if (x < TrilhoE || x > TrilhoD) {   ; fora do trilho: barra e peixe nao contam
            lS := -1
            continue
        }

        ; --- conta os pixels de barra (pra janela deslizante) ---
        if (c = 4)
            cntB++
        Pre[x - TrilhoE + 1] := cntB

        ; --- maior pedaco "medio" (so pra medir a largura da barra) ---
        if (c = 3)
            blk++
        else if (c = 4) {
            if (runS < 0)
                runS := x
            else if (x - lastB - 1 > gap) {      ; buraco grande: fecha o pedaco anterior
                if (lastB - runS > bestE - bestS)
                    bestS := runS, bestE := lastB
                runS := x
            }
            lastB := x
        }

        ; --- peixe: pedacos claros fininhos (3 a 10px) ---
        if (c = 2) {
            if (lS < 0)
                lS := x
        } else if (lS >= 0) {
            w := x - lS
            if (w >= 3 * S && w <= 10 * S)
                cands.Push(lS + (w - 1) / 2)     ; guarda o meio do pedaco como candidato
            lS := -1
        }
    }
    if (runS >= 0 && lastB - runS > bestE - bestS)
        bestS := runS, bestE := lastB
    n := TrilhoD - TrilhoE + 1                   ; tamanho do trilho
    runW := (bestS >= 0) ? bestE - bestS + 1 : 0

    ; --- caixa: o par de bracos brancos mais largo (40 a 180px) com o losango preto no meio ---
    ; (riscos brancos do golpe da vara nao tem losango entre eles, entao nao viram caixa)
    CaixaE := -1, CaixaD := -1
    Loop, % wIni.Length()
    {
        i := A_Index, j := i + 1
        while (j <= wIni.Length()) {
            sp := wFim[j] - wIni[i]
            if (sp >= 40 * S && sp <= 180 * S && (CaixaE < 0 || sp > CaixaD - CaixaE)
                && LosangoNoMeio((wIni[i] + wFim[j]) / 2))
                CaixaE := wIni[i], CaixaD := wFim[j]
            j++
        }
    }

    ; --- largura: mediana das ultimas 15 larguras limpas (sem caixa, pedaco grande) ---
    if (CaixaE < 0 && runW >= 150 * S && runW <= 0.6 * n) {   ; largura plausivel (no seu jogo: ~40% do trilho)
        LargAnel.Push(runW)
        if (LargAnel.Length() > 15)
            LargAnel.RemoveAt(1)
    }
    larg := Mediana(LargAnel)

    ; --- janela deslizante ---
    if (larg > 0) {
        best := -1, bs := 0
        prev := (BarraE >= 0) ? BarraE - TrilhoE : -1   ; onde a barra tava na foto anterior
        pos := 0
        while (pos <= n - larg) {
            sc := Pre[pos + larg] - Pre[pos]            ; pixels de barra dentro da janela
            ; empate (ponta escondida): fica com a posicao mais perto da anterior
            if (sc > best || (sc = best && prev >= 0 && Abs(pos - prev) < Abs(bs - prev)))
                best := sc, bs := pos
            pos++
        }
        bxE := TrilhoE + bs, bxD := bxE + larg - 1
        ok := (best >= 0.6 * larg)                      ; pelo menos 60% da barra visivel
    } else {
        bxE := bestS, bxD := bestE                      ; ainda sem largura: usa o maior pedaco
        ok := (bestS >= 0 && runW >= 100 * S)
    }
    if (bxD - bxE + 1 > 0.6 * n)
        ok := false                                     ; "barra" do tamanho do trilho todo = cenario escuro

    ; --- tem minigame? barra + trilho quase todo preto em volta ---
    ; e as divisorias fixas do trilho tem que aparecer onde a barra nao tampa: e a "assinatura"
    ; do minigame. Lugar escuro (tipo a arena da Scylla) nao tem divisoria nenhuma.
    MinigameOn := false
    if (ok) {
        fora := n - (bxD - bxE + 1)
        if (blk >= 0.5 * fora && DivisoriasVisiveis(bxE, bxD))
            MinigameOn := true
    }
    if (!MinigameOn) {
        BarraE := -1, BarraD := -1, CaixaE := -1, CaixaD := -1
        PeixeX := -1, PeixePerdido := 0, BarraLarg := 0, LargAnel := []
        CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
        return false
    }
    BarraE := bxE, BarraD := bxD, BarraLarg := bxD - bxE + 1

    ; --- peixe: o candidato mais perto de onde ele tava (ele nao "teleporta") ---
    if (PeixeX < 0)
        PeixeX := (BarraE + BarraD) / 2      ; o peixe comeca no meio da barra
    melhor := ""
    for i, fx in cands {
        pula := false
        for j, f in Divisorias {             ; e uma divisoria fixa? ignora
            if (Abs(fx - f) <= 4 * S) {
                pula := true
                break
            }
        }
        if (pula || Abs(fx - BarraE) <= 4 * S || Abs(fx - BarraD) <= 4 * S)   ; ponta da barra? ignora
            continue
        if (melhor = "" || Abs(fx - PeixeX) < Abs(melhor - PeixeX))
            melhor := fx
    }
    if (melhor != "" && (Abs(melhor - PeixeX) <= 60 * S || PeixePerdido >= 15))
        PeixeX := melhor, PeixePerdido := 0
    else
        PeixePerdido++                       ; nao achou: fica com a ultima posicao boa

    ; --- caixa acesa? em 2 linhas, quase todo o lado de dentro da caixa fica branco ---
    CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    if (CaixaE >= 0) {
        Acesa1 := FracaoClara(0)             ; linha 0 da foto = 1a linha do brilho
        Acesa2 := FracaoClara(LinhaB2)       ; 2a linha do brilho
        ; so vale com a mira ja fechada (no fim da contagem) E as 2 linhas acesas
        CaixaAcesa := (CaixaD - CaixaE <= 80 * S && Acesa1 >= FracaoAcesa && Acesa2 >= FracaoAcesa)
    }
    return true
}

; ============================================================
;  BLACK FAIRY (PASSO 8)
; ============================================================
; Acha a barra pelas cordas do braco da guitarra (dentro da barra nao tem corda) e o peixe
; pela ponta clara da espada logo abaixo da barra. Deixa tudo nas mesmas variaveis do Ver()
; (BarraE, BarraD, PeixeX...), entao o controle da barra funciona igualzinho.
VerBF() {
    global
    local n, x, cx, k, y, cont, px, g, low, i, c, ini, fim, w, cand, L, Kj, pad, NN, Pin, Pk, j, lo
    local melhor, melhorE, sc, ee, E, D, dIn, dKn, fCor, fKn, cands, fx, r, b, mn, mx, base, q, br, brMax, xMax

    ; --- 1) de 2 em 2 px no braco: essa coluna tem corda? (corda clara, vao escuro logo abaixo) ---
    low := [], n := 0
    x := BF_BracoE
    while (x <= BF_BracoD) {
        cx := Round((x - FaixaE) * S)
        cont := 0
        for k, y in BF_Cordas {
            px := NumGet(CapBits + (BF_LinhaCorda[k] + cx) * 4, 0, "UInt")
            g := (px >> 8) & 0xFF                                   ; canal verde da corda
            px := NumGet(CapBits + (BF_LinhaVao[k] + cx) * 4, 0, "UInt")
            if (g - ((px >> 8) & 0xFF) >= 10)                      ; mais clara que o vao = corda
                cont++
        }
        n++, low[n] := (cont <= 1) ? 1 : 0       ; 1 = sem corda (a barra, ou algo por cima)
        x += 2
    }

    ; --- 2) largura da barra: junta pedacos sem corda separados por ate 40px (espada/cruz no meio) ---
    ini := 0, fim := 0, cand := []
    Loop, % n + 1
    {
        i := A_Index
        if (i <= n && low[i]) {
            if (!ini)
                ini := i
            fim := i
        } else if (ini) {
            if (cand.Length() && ini - cand[cand.Length()][2] <= 20)
                cand[cand.Length()][2] := fim
            else
                cand.Push([ini, fim])
            ini := 0
        }
    }
    for i, c in cand {
        w := (c[2] - c[1] + 1) * 2
        if (c[1] > 2 && c[2] < n - 1 && w >= 100 && w <= 450) {    ; inteira (nao encosta nas pontas)
            BF_Larg.Push(w)
            if (BF_Larg.Length() > 7)
                BF_Larg.RemoveAt(1)
        }
    }
    L := BF_Larg.Length() ? Mediana(BF_Larg) : 294
    Kj := Round(L / 2)

    ; --- 3) janela deslizante do tamanho da barra: fica onde tem mais "sem corda" dentro e
    ;        corda logo fora. Fora do braco (nao tem corda pra ver) vale metade. ---
    pad := 25, NN := n + 2 * pad
    Pin := [], Pk := [], Pin[0] := 0, Pk[0] := 0
    Loop, % NN
    {
        j := A_Index
        if (j <= pad || j > pad + n)
            Pin[j] := Pin[j - 1] + 1, Pk[j] := Pk[j - 1]
        else
            lo := low[j - pad], Pin[j] := Pin[j - 1] + 2 * lo, Pk[j] := Pk[j - 1] + lo
    }
    melhor := "", melhorE := 0
    ee := 3
    while (ee <= NN - Kj - 3) {
        sc := (Pin[ee + Kj] - Pin[ee]) - 2 * ((Pk[ee] - Pk[ee - 3]) + (Pk[ee + Kj + 3] - Pk[ee + Kj]))
        E := BF_BracoE + (ee - pad) * 2
        if (melhor = "" || sc > melhor || (sc = melhor && BF_PrevE >= 0 && Abs(E - BF_PrevE) < Abs(melhorE - BF_PrevE)))
            melhor := sc, melhorE := E
        ee++
    }
    E := melhorE, D := E + L - 1

    ; --- 4) e minigame mesmo? dentro quase tudo sem corda, fora (no braco) quase tudo com corda ---
    dIn := 0, dKn := 0, fCor := 0, fKn := 0
    Loop, % n
    {
        x := BF_BracoE + (A_Index - 1) * 2
        if (x >= E && x <= D)
            dKn++, dIn += low[A_Index]
        else
            fKn++, fCor += 1 - low[A_Index]
    }
    MinigameOn := (dKn >= 20 && dIn >= 0.8 * dKn && fCor >= 0.6 * fKn)
    CaixaE := -1, CaixaD := -1, CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    if (!MinigameOn) {
        BarraE := -1, BarraD := -1, PeixeX := -1, PeixePerdido := 0, BarraLarg := 0
        return false
    }
    BF_PrevE := E
    BarraE := Round((E - FaixaE) * S), BarraD := Round((D - FaixaE) * S), BarraLarg := BarraD - BarraE + 1

    ; --- 5) peixe: a ponta da espada, clara e cinza (sem cor), na linha logo abaixo da barra ---
    cands := [], base := BF_LinhaPeixeOff
    x := 600
    while (x <= 1280) {
        px := NumGet(CapBits + (base + Round((x - FaixaE) * S)) * 4, 0, "UInt")
        r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
        mn := Min(r, g, b), mx := Max(r, g, b)
        if (mn >= 0x70 && mx - mn <= 0x1C) {
            ; achou um pixel cinza claro: o mais claro daqui e dos 2 vizinhos e o meio da espada
            brMax := 0, xMax := x
            Loop, 3
            {
                q := x + A_Index - 2
                px := NumGet(CapBits + (base + Round((q - FaixaE) * S)) * 4, 0, "UInt")
                br := Max((px >> 16) & 0xFF, (px >> 8) & 0xFF, px & 0xFF)
                if (br > brMax)
                    brMax := br, xMax := q
            }
            if (brMax >= 0xA0 && BFConfirmaEspada(xMax)) {   ; e a espada tambem aparece 1 linha acima?
                cands.Push(xMax)
                x += 12                          ; pula o resto dessa espada
                continue
            }
        }
        x += 2
    }
    if (PeixeX < 0)
        PeixeX := (BarraE + BarraD) / 2          ; o peixe comeca no meio da barra
    melhor := ""
    for i, fx in cands {
        fx := (fx - FaixaE) * S
        if (melhor = "" || Abs(fx - PeixeX) < Abs(melhor - PeixeX))
            melhor := fx
    }
    if (melhor != "" && (Abs(melhor - PeixeX) <= 80 * S || PeixePerdido >= 10))
        PeixeX := melhor, PeixePerdido := 0
    else
        PeixePerdido++                           ; nao achou: fica com a ultima posicao boa
    return true
}

; Confirma a espada na linha logo acima: tem que ter um pixel cinza claro ali perto tambem.
BFConfirmaEspada(x) {
    global CapBits, BF_LinhaPeixe2Off, FaixaE, S
    Loop, 5
    {
        px := NumGet(CapBits + (BF_LinhaPeixe2Off + Round((x + A_Index - 3 - FaixaE) * S)) * 4, 0, "UInt")
        r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
        if (Min(r, g, b) >= 0x70 && Max(r, g, b) - Min(r, g, b) <= 0x1C && Max(r, g, b) >= 0x90)
            return true
    }
    return false
}

; Soul Judgement: ve se o cutelo ta na tela (plaquinha branca do "F"), acha a faixa escura na
; lamina e aperta a tecla especial quando ela chegar na estrela. Devolve true se apertou.
VerSJ() {
    global
    local agora, base, x, px, brancos, run, rs, c, k, ob, v, tChega, tAperto, escuro

    agora := Agora()
    FotografarCamera(SJCam)
    ; --- 1) a plaquinha branca do F ta ai? (= o cutelo ta na tela) ---
    base := Round((SJ_PlacaY - SJ_Y0) * S) * SJCam.w
    brancos := 0, x := SJ_PlacaE
    while (x <= SJ_PlacaD) {
        px := NumGet(SJCam.bits + (base + Round((x - SJ_X0) * S)) * 4, 0, "UInt")
        if (((px >> 16) & 0xFF) >= 0xE0 && ((px >> 8) & 0xFF) >= 0xE0 && (px & 0xFF) >= 0xE0)
            brancos++
        x += 2
    }
    ; em lugar claro (Atlantis) o fundo todo e branco: a plaquinha de verdade tem o "F" preto
    ; no meio e o losango escuro em volta (acima dela e dos lados)
    if (brancos >= 18 && !SJPlacaDeVerdade())
        brancos := 0
    if (brancos < 18) {                          ; (sao ~35 pontos; o "F" preto tampa uns 5)
        if (SJAtivo && A_TickCount - SJVistoT > 400)
            SJAtivo := false, SJFeito := false, SJObs := [], SJX := -1
        return false
    }
    if (!SJAtivo) {                              ; acabou de aparecer
        SJAtivo := true, SJFeito := false, SJObs := [], SJX := -1
        if (GravarFlagrantes && !FlagAte && FlagN < FlagranteMax)
            ComecarFlagrante("sj", 0, 1500)      ; fotos do cutelo (pra conferir)
    }
    SJVistoT := A_TickCount
    if (SJFeito)                                 ; ja apertou pra esse cutelo
        return false

    ; --- 2) a faixa: pedaco quase preto (3 a 16px) na linha do meio, confirmado nas outras 2 ---
    SJX := -1
    base := Round((SJ_Linhas[2] - SJ_Y0) * S) * SJCam.w
    run := 0, rs := 0, x := SJ_E
    while (x <= SJ_D + 1) {
        escuro := false
        if (x <= SJ_D) {
            px := NumGet(SJCam.bits + (base + Round((x - SJ_X0) * S)) * 4, 0, "UInt")
            escuro := (((px >> 16) & 0xFF) <= 0x40 && ((px >> 8) & 0xFF) <= 0x40 && (px & 0xFF) <= 0x40)
        }
        if (escuro) {
            if (!run)
                rs := x
            run++
        } else if (run) {
            if (run >= 3 && run <= 16) {
                c := rs + (run - 1) / 2
                if (SJEscuro(SJ_Linhas[1], c) && SJEscuro(SJ_Linhas[3], c)) {
                    SJX := c
                    break
                }
            }
            run := 0
        }
        x++
    }
    if (SJX < 0)
        return false
    SJObs.Push([agora, SJX])
    if (SJObs.Length() > 10)
        SJObs.RemoveAt(1)

    ; --- 3) ja ta em cima da estrela? aperta ja ---
    if (Abs(SJX - SJ_Alvo) <= 3)
        return ApertarSJ()
    ; --- 4) velocidade (comparando com uma foto de pelo menos 40ms atras) e hora de chegar ---
    v := 0, k := SJObs.Length() - 1
    while (k >= 1) {
        ob := SJObs[k]
        if (agora - ob[1] >= 40) {
            v := (SJX - ob[2]) / (agora - ob[1])         ; px por ms (negativo = indo pra esquerda)
            break
        }
        k--
    }
    if ((v < -0.05 && SJX > SJ_Alvo) || (v > 0.05 && SJX < SJ_Alvo)) {
        tChega := agora + (SJ_Alvo - SJX) / v            ; hora que ela chega na estrela
        tAperto := tChega - SJ_Antecedencia
        if (tAperto - Agora() <= EsperaFina) {
            while (Agora() < tAperto)                     ; falta menos de 1 foto: espera o ms certinho
                DllCall("Sleep", "UInt", 1)
            return ApertarSJ()
        }
    }
    return false
}

; A plaquinha branca e a do cutelo mesmo? Confere o "F" preto no meio e o losango escuro em volta.
SJPlacaDeVerdade() {
    global SJCam, SJ_X0, SJ_Y0, SJ_PlacaY, S
    ; 1) o "F": algum ponto escuro no meio da plaquinha (x 956 a 966)
    base := Round((SJ_PlacaY - SJ_Y0) * S) * SJCam.w, f := 0, x := 956
    while (x <= 966) {
        if (SJMin(base, x) <= 0x60)
            f++
        x += 2
    }
    ; 2) dos lados da plaquinha (x 910-920 e 1002-1012): escuro
    lados := 0
    for i, x in [910, 914, 918, 1004, 1008, 1012]
        if (SJMin(base, x) <= 0x60)
            lados++
    ; 3) logo acima (linha 712, x 930-990): escuro na maior parte
    base := Round((SJ_PlacaY - 12 - SJ_Y0) * S) * SJCam.w, cima := 0, x := 930
    while (x <= 990) {
        if (SJMin(base, x) <= 0x60)
            cima++
        x += 4
    }
    return (f >= 1 && lados >= 4 && cima >= 10)        ; (16 pontos em cima)
}

; Menor canal (r, g ou b) do pixel x de uma linha da foto do cutelo.
SJMin(base, x) {
    global SJCam, SJ_X0, S
    px := NumGet(SJCam.bits + (base + Round((x - SJ_X0) * S)) * 4, 0, "UInt")
    return Min((px >> 16) & 0xFF, (px >> 8) & 0xFF, px & 0xFF)
}

; O pixel (x, y) da lamina (ou um dos vizinhos) e quase preto?
SJEscuro(y, x) {
    global SJCam, SJ_X0, SJ_Y0, S
    base := Round((y - SJ_Y0) * S) * SJCam.w
    Loop, 5
    {
        px := NumGet(SJCam.bits + (base + Round((x + A_Index - 3 - SJ_X0) * S)) * 4, 0, "UInt")
        if (((px >> 16) & 0xFF) <= 0x40 && ((px >> 8) & 0xFF) <= 0x40 && (px & 0xFF) <= 0x40)
            return true
    }
    return false
}

ApertarSJ() {
    global
    Send, {%TeclaParry%}
    SJFeito := true, SJs++
    return true
}

; Mediana de uma lista de numeros (o do meio depois de ordenar). Ignora valores "fora da curva".
Mediana(lista) {
    if (!lista.Length())
        return 0
    txt := ""
    for i, v in lista
        txt .= v "`n"
    txt := RTrim(txt, "`n")
    Sort, txt, N                         ; ordena como numero
    partes := StrSplit(txt, "`n")
    return partes[Ceil(partes.Length() / 2)]
}

; As divisorias do trilho que a barra (e a caixa) NAO tampam estao aparecendo?
; Precisa de pelo menos 2 e de metade delas. Nos seus videos isso so falha nas fotos de
; transicao (minigame abrindo/fechando), o que ate ajuda.
DivisoriasVisiveis(bE, bD) {
    global Divisorias, TrilhoE, TrilhoD, CaixaE, CaixaD, CapBits, CapW, CapH, S
    linha := (CapH - 1) * CapW, esperadas := 0, vistas := 0
    for i, f in Divisorias {
        f := Round(f)
        if (f < TrilhoE || f > TrilhoD)
            continue
        if (f >= bE - 6 * S && f <= bD + 6 * S)              ; embaixo da barra: nao da pra ver
            continue
        if (CaixaE >= 0 && f >= CaixaE - 6 * S && f <= CaixaD + 6 * S)
            continue                                         ; embaixo da caixa: tambem nao
        esperadas++
        x := f - 2
        while (x <= f + 2) {                                 ; procura um pixel claro em f-2..f+2
            px := NumGet(CapBits + (linha + x) * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            if (r >= 0x78 && b >= 0x88 && !(r >= 0xD0 && g >= 0xD0 && b >= 0xD0)) {
                vistas++
                break
            }
            x++
        }
    }
    if (esperadas = 0)
        return true
    if (esperadas < 2)
        return (vistas = esperadas)
    return (vistas >= 2 && vistas >= 0.5 * esperadas)
}

; A caixa de verdade tem um losango preto no meio (o "!"). Conta pixels bem escuros no centro.
LosangoNoMeio(c) {
    global CapBits, CapW, CapH, S
    base := (CapH - 1) * CapW, escuros := 0     ; base = comeco da linha da barra na foto
    x := Round(c - 8 * S)
    while (x <= c + 8 * S) {
        px := NumGet(CapBits + (base + x) * 4, 0, "UInt")
        if (((px >> 16) & 0xFF) <= 0x30 && ((px >> 8) & 0xFF) <= 0x30 && (px & 0xFF) <= 0x30)
            escuros++
        x++
    }
    return (escuros >= 6 * S)                   ; no video: caixa de verdade 9-14, falsa 0
}

; Que fracao (0 a 1) dos pixels de dentro da caixa, numa linha da foto, ta quase branca?
; Olha so as laterais (entre o braco e o losango), que e onde o brilho aparece.
FracaoClara(lin) {
    global CapBits, CapW, CaixaE, CaixaD, S, BrilhoMinimo
    w := CaixaD - CaixaE, base := lin * CapW, claros := 0, n := 0
    Loop, 2
    {
        if (A_Index = 1)                        ; lado esquerdo
            x := Ceil(CaixaE + 7 * S), fim := CaixaE + w * 0.28 - 1
        else                                    ; lado direito
            x := Floor(CaixaD - w * 0.28) + 1, fim := CaixaD - 6 * S
        while (x <= fim) {
            px := NumGet(CapBits + (base + x) * 4, 0, "UInt")
            if (((px >> 16) & 0xFF) + ((px >> 8) & 0xFF) + (px & 0xFF) >= BrilhoMinimo * 3)
                claros++
            n++, x++
        }
    }
    return n ? claros / n : 0
}

; Mexe os marcadores coloridos: AZUL = barra, VERMELHO = peixe,
; AMARELO = caixa do parry (fica VERDE quando brilha = hora de apertar).
MostrarVisao() {
    global
    local brilhou, cor
    if (!MinigameOn) {
        EsconderMarcadores()
        return
    }
    Marcador("MBarra", CapX + BarraE, MarcaY, BarraD - BarraE + 1, 5)
    Marcador("MPeixe", Round(CapX + PeixeX - 3), MarcaY - 14, 7, 12)
    if (CaixaE >= 0) {
        brilhou := CaixaAcesa
        if (brilhou != CaixaVerde) {             ; so troca a cor quando muda (economiza tempo)
            CaixaVerde := brilhou
            cor := brilhou ? "00FF00" : "FFD700"
            Gui, MCaixa:Color, %cor%
        }
        Marcador("MCaixa", CapX + CaixaE, MarcaY + 7, CaixaD - CaixaE + 1, 5)
    } else
        Esconder("MCaixa")
    ; PASSO 8: risquinho roxo em cima da faixa do Soul Judgement (onde o macro ta vendo ela)
    if (Vara = "Black Fairy" && SJAtivo && SJX >= 0)
        Marcador("MSJ", Round(SJCam.x + (SJX - SJ_X0) * S) - 2, SJCam.y - 26, 5, 18)
    else
        Esconder("MSJ")
}

; Monta o texto de status com o que o macro ta vendo.
TextoVisao(fps) {
    global
    local t
    t := "Visao: " fps " fotos/s | tela " TelaTxt "`n"
    t .= "Tempo: foto " Round(TFoto, 1) "ms + analise " Round(TVer, 1) "ms + marcadores " Round(TMarca, 1) "ms`n"
    if (Vara = "Black Fairy")
        t .= "Soul Judgement: " (SJAtivo ? "NA TELA | faixa em " Round(SJX) " (estrela " SJ_Alvo ")" : "-")
            . " | apertou " SJs "x`n"
    if (!MinigameOn)
        return t "Minigame: nao encontrado"
    t .= "Barra: " CapX + BarraE " a " CapX + BarraD " | Peixe: " Round(CapX + PeixeX)
    if (CaixaE >= 0)
        t .= "`nCaixa: " CapX + CaixaE " a " CapX + CaixaD " | Acesa: " Round(Acesa1 * 100) "% / " Round(Acesa2 * 100) "%"
            . (CaixaAcesa ? "  <<< ACENDEU!" : "")
    return t
}


; ============================================================
;  ETAPAS (PASSO 3)
; ============================================================

; Troca de etapa e marca a hora (pra saber ha quanto tempo ta nela).
MudarEtapa(nova) {
    global Etapa, EtapaT
    Etapa := nova, EtapaT := A_TickCount
}

; Lanca a vara: poe o mouse no meio da tela (longe da hotbar e dos botoes), segura e solta.
; PASSO 11.1: confere se o jogo PEGOU o clique. Enquanto o clique ta segurado (carregando o
; lancamento) o Fisch esconde a moldura branca da hotbar; se ela continua la, o jogo nao sentiu
; o clique (ex.: a vara ainda tava terminando de ser puxada). Nesse caso solta logo.
; Devolve 1 = pegou, 0 = NAO pegou, -1 = nao deu pra conferir.
Lancar() {
    global RobloxID, TempoLancar, Lancamentos, LancarJeito, VaraX, S, ConferirVara, HotbarDesistiu, LancarDiag
    ClientRect(RobloxID, x, y, w, h)
    mx := x + w // 2, my := Round(y + h * 0.35)       ; meio da tela, um pouco pra cima
    ; PASSO 11.2: 4 jeitos de clicar (se o jogo nao pegar um, a proxima tentativa usa o seguinte)
    ;   1 = move o mouse e clica com Send        2 = igual, com SendInput
    ;   3 = poe o mouse com SetCursorPos, da uma mexida "de verdade" (relativa) e clica direto pelo Windows
    ;   4 = NAO move o mouse (clica onde ele ta, igual o DeepFish), so da a mexidinha relativa
    if (LancarJeito <= 2) {
        MouseMove, %mx%, %my%, 0
        Sleep, 20
        MouseMove, % mx + 1, %my%, 0                   ; mexe 1px e volta (o Roblox "acorda" o mouse)
        Sleep, 20
        MouseMove, %mx%, %my%, 0
    } else {
        if (LancarJeito = 3)
            DllCall("SetCursorPos", "Int", mx, "Int", my)
        Sleep, 20
        DllCall("mouse_event", "UInt", 0x0001, "Int", 2, "Int", 0, "UInt", 0, "UPtr", 0)
        Sleep, 20
        DllCall("mouse_event", "UInt", 0x0001, "Int", -2, "Int", 0, "UInt", 0, "UPtr", 0)
    }
    Sleep, 30
    ; anota o que ta embaixo do mouse (se nao for o Roblox, alguma janela ta roubando o clique)
    MouseGetPos, px, py, janela
    WinGet, prog, ProcessName, ahk_id %janela%
    WinGetClass, classe, ahk_id %janela%
    WinGet, progAtivo, ProcessName, A
    LancarDiag := "mouse em " px "," py " (alvo " mx "," my ") sobre " prog " [" classe "]"
        . (janela = RobloxID ? "" : " <- NAO E A JANELA DO ROBLOX") " | janela ativa: " progAtivo
    if (LancarJeito = 1)
        Send, {LButton down}                           ; segura o clique...
    else if (LancarJeito = 2)
        SendInput, {LButton down}
    else
        DllCall("mouse_event", "UInt", 0x0002, "Int", 0, "Int", 0, "UInt", 0, "UPtr", 0)
    t0 := A_TickCount
    pegou := -1
    if (ConferirVara && !HotbarDesistiu && VaraX >= 0) {
        pegou := 0
        Sleep, 300
        Loop, 6 {                                      ; olha a moldura durante o clique segurado
            hx := SlotNaMao()
            if (hx < 0 || Abs(hx - VaraX) > 15 * S) {
                pegou := 1                             ; sumiu: o jogo ta carregando o lancamento
                break
            }
            Sleep, 100
        }
    }
    if (pegou != 0) {                                  ; pegou (ou nao deu pra conferir): segura o resto
        resto := TempoLancar - (A_TickCount - t0)
        if (resto > 0)
            Sleep, %resto%
    }
    if (LancarJeito = 1)
        Send, {LButton up}                             ; ...e solta: a vara e lancada
    else if (LancarJeito = 2)
        SendInput, {LButton up}
    else
        DllCall("mouse_event", "UInt", 0x0004, "Int", 0, "Int", 0, "UInt", 0, "UPtr", 0)
    Lancamentos++
    return pegou
}

; Texto da etapa atual, pro status.
TextoEtapa() {
    global Etapa, EtapaT, Lancamentos, Minigames, Segurando, VelBarra, FramesMg, FramesDentro, UltimoDentro
    global ConferirVara, VaraVista
    global CaixaE, Parries, UltimaCaixaT, FlagAte, FlagN, Parries2, Ret
    seg := Round((A_TickCount - EtapaT) / 1000, 1)     ; ha quantos segundos ta nessa etapa
    if (Etapa = "ESPERAR")
        t := "esperando o peixe (Enter pro shake) " seg "s" (ConferirVara ? " | vara na mao: " (VaraVista ? "sim" : "nao vi") : "")
    else if (Etapa = "MINIGAME") {
        t := "MINIGAME! macro controlando " seg "s | clique: " (Segurando ? "SEGURANDO" : "solto")
            . ((UltimaCaixaT && A_TickCount - UltimaCaixaT < 300) ? " | ALVO: CAIXA DO PARRY" : " | alvo: peixe")
        t .= "`nVelocidade da barra: " Round(VelBarra) " px/s | peixe dentro da barra: "
            . (FramesMg ? Round(FramesDentro * 100 / FramesMg) : 0) "%"
    }
    else if (Etapa = "DEPOIS")
        t := "acabou! peixe ficou dentro da barra " UltimoDentro "% do tempo. Ja ja lanca de novo"
    else
        t := Etapa
    return "ETAPA: " t "`nLancou " Lancamentos "x | Minigames: " Minigames " | Parries: " Parries " + 2os: " Parries2
        . (Ret != "" ? " | BOLA VOLTANDO (" Ret ")" : "")
        . (FlagAte ? " | TIRANDO FOTOS DO FLAGRANTE " FlagN : "")
}


; ============================================================
;  CONTROLE DA BARRA (PASSO 4, melhorado no 5.1)
; ============================================================
; Como o minigame funciona: SEGURAR o clique empurra a barra pra direita,
; SOLTAR deixa ela "cair" pra esquerda. A barra tem embalo, e o jogo ainda
; demora um pouquinho pra sentir o clique.
; Por isso o macro faz uma mini-simulacao a cada foto:
;   1) pega a posicao e a velocidade da barra agora;
;   2) "anda com ela pro futuro" usando os cliques que JA mandou e o jogo ainda nao sentiu;
;   3) calcula quanto ela ainda andaria se freasse nesse ponto (distancia de frenagem).
; Se o alvo ta depois desse ponto de parada: segura. Se ta antes: solta.
; E o mesmo que frear o carro contando o tempo de reacao e o embalo, nao so a distancia.

; Zera tudo pra um minigame novo.
IniciarMinigame() {
    global
    Hist := [], Cliques := [], FramesMg := 0, FramesDentro := 0, VelBarra := 0
    ParryFeito := false, SemCaixaDesde := 0, CaixaVistaN := 0, UltimaCaixaT := 0
    Ret := "", RetAlvoX := -1, FundoN := 0, Fundo := []
    Loop, % BandaLinhas * BandaNX
        Fundo[A_Index] := 0               ; ainda nao sabe o que e cenario: comeca tudo em 0
    LogBuf := "", LogT0 := Agora(), LogN++
    SJAtivo := false, SJFeito := false, SJObs := [], SJX := -1
    SemPeixeSeguidos := 0                ; o peixe mordeu: vigia volta pro zero
    Anotar("peixe mordeu - minigame (" Etapa ", " Round((A_TickCount - EtapaT) / 1000, 1) "s depois)")
    UltimoClique := 0                   ; 0 = "faz tempo que nao clica" -> ja da o toque de inicio
    MudarEtapa("MINIGAME")
}

; Decide se segura ou solta o clique pra levar o centro da barra ate "alvo".
Controlar(alvo) {
    global
    local centro, agora, v, n, acel, vmax, passo, minC, maxC, xp, vp, tau, freio, prevista, dz, quer

    centro := (BarraE + BarraD) / 2
    agora := Agora()

    ; --- velocidade: compara com onde a barra tava ~50ms atras (foto a foto treme muito) ---
    n := Hist.Length()
    if (n && Abs(centro - Hist[n][2]) > 80 * S)
        Hist := []                       ; pulou demais numa foto so = erro de leitura: recomeca
    Hist.Push([agora, centro])
    while (Hist.Length() > 2 && agora - Hist[2][1] >= 50)
        Hist.RemoveAt(1)                 ; joga fora as posicoes velhas (guarda ~50ms)
    v := 0
    if (Hist.Length() >= 2 && agora - Hist[1][1] >= 15)
        v := (centro - Hist[1][2]) * 1000 / (agora - Hist[1][1])   ; pixels por segundo
    VelBarra := v

    ; --- mini-simulacao: onde a barra vai estar quando o jogo sentir o clique de agora ---
    acel := Aceleracao * S, vmax := 900 * S, passo := 5           ; passos de 5ms
    minC := TrilhoE + BarraLarg / 2, maxC := TrilhoD - BarraLarg / 2   ; centro nao passa das paredes
    xp := centro, vp := v
    tau := agora - 25                    ; a velocidade medida e a media dos ultimos ~50ms
    while (tau < agora + Atraso) {
        vp += (CliqueEm(tau - Atraso) ? acel : -acel) * passo / 1000   ; o clique que o jogo sente ai
        vp := Max(-vmax, Min(vmax, vp))
        xp += vp * passo / 1000
        if (xp < minC)
            xp := minC, vp := Max(vp, 0) ; bateu na parede da esquerda
        if (xp > maxC)
            xp := maxC, vp := Min(vp, 0) ; bateu na parede da direita
        tau += passo
    }
    freio := vp * Abs(vp) / (2 * acel)   ; quanto ainda anda se frear ali (+ direita, - esquerda)
    prevista := xp + freio               ; onde ela PARARIA
    PrevistaLog := prevista              ; guarda pro gravador

    ; --- decisao ---
    dz := ZonaMorta * S
    if (alvo > prevista + dz)
        quer := true                     ; alvo depois do ponto de parada: segura
    else if (alvo < prevista - dz)
        quer := false                    ; alvo antes do ponto de parada: solta
    else
        quer := (vp < 0)                 ; ja vai parar em cima: so segura se estiver caindo
    if (!quer && A_TickCount - UltimoClique > ToqueSemClique)
        quer := true                     ; muito tempo sem clicar: da um toque
    if (quer)
        UltimoClique := A_TickCount

    ; --- so manda o clique quando MUDA (nao fica mandando "segura" 60x por segundo) ---
    if (quer != Segurando) {
        Segurando := quer
        Cliques.Push([agora, quer])      ; anota o clique pra simulacao das proximas fotos
        Send % quer ? "{LButton down}" : "{LButton up}"
    }
    while (Cliques.Length() > 1 && agora - Cliques[2][1] > 1000)
        Cliques.RemoveAt(1)              ; cliques de mais de 1s atras nao importam mais
}

; Tava segurando o clique no instante t? (olha a lista de cliques que o macro mandou)
CliqueEm(t) {
    global Cliques
    i := Cliques.Length()
    while (i >= 1) {
        if (Cliques[i][1] <= t)
            return Cliques[i][2]
        i--
    }
    return false                         ; antes do primeiro clique: solto
}

; ============================================================
;  2o PARRY (PASSO 6)
; ============================================================
; Linha do tempo no seu video da Scylla:
;   1o parry -> a bola sobe (some da faixa em ~0,3s) -> fica ~1s la em cima ->
;   desce acelerando (na Scylla: ~0,25s da faixa 600 ate parar no trilho) -> para no
;   trilho ~0,1s -> se ninguem apertou, MISS.
; Etapas: SAIDA (ve pra que lado ela subiu e preve onde cai) -> VOO (leva a barra pra la
; e, quando ve ela descendo, calcula a hora que encosta). Sem ver a descida: relogio.

; Cria uma "camera" (pedaco de memoria que recebe fotos da tela) de w x h pixels.
NovaCamera(w, h) {
    cam := {w: w, h: h}
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    cam.dc := DllCall("CreateCompatibleDC", "Ptr", hdcTela, "Ptr")
    VarSetCapacity(bi, 40, 0)
    NumPut(40, bi, 0, "UInt"), NumPut(w, bi, 4, "Int"), NumPut(-h, bi, 8, "Int")
    NumPut(1, bi, 12, "UShort"), NumPut(32, bi, 14, "UShort")
    bits := 0
    cam.bmp := DllCall("CreateDIBSection", "Ptr", cam.dc, "Ptr", &bi, "UInt", 0
        , "Ptr*", bits, "Ptr", 0, "UInt", 0, "Ptr")
    cam.bits := bits
    cam.old := DllCall("SelectObject", "Ptr", cam.dc, "Ptr", cam.bmp, "Ptr")
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
    return cam
}

ApagarCamera(cam) {
    DllCall("SelectObject", "Ptr", cam.dc, "Ptr", cam.old)
    DllCall("DeleteObject", "Ptr", cam.bmp)
    DllCall("DeleteDC", "Ptr", cam.dc)
}

; Tira a foto da tela na posicao (cam.x, cam.y).
FotografarCamera(cam) {
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    DllCall("gdi32\BitBlt", "Ptr", cam.dc, "Int", 0, "Int", 0, "Int", cam.w, "Int", cam.h
        , "Ptr", hdcTela, "Int", cam.x, "Int", cam.y, "UInt", 0x00CC0020)
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
}

; Aprende o que e escuro "de sempre" na faixa (cenario, personagem parado...).
; Cada ponto guarda uma media: perto de 1 = quase sempre escuro = cenario, nao e a bola.
AtualizarFundo() {
    global
    local idx, base, bits, px, escuro
    FotografarCamera(Banda)
    idx := 0, bits := Banda.bits
    Loop, % BandaLinhas
    {
        base := Round((A_Index - 1) * BandaPasso * S) * Banda.w    ; comeco da linha na foto
        Loop, % BandaNX
        {
            idx++
            px := NumGet(bits + (base + (A_Index - 1) * 3) * 4, 0, "UInt")
            escuro := (((px >> 16) & 0xFF) <= EscuroBola && ((px >> 8) & 0xFF) <= EscuroBola && (px & 0xFF) <= EscuroBola)
            Fundo[idx] := Fundo[idx] * 0.9 + (escuro ? 0.1 : 0)
        }
    }
}

; Procura a bola na faixa: o maior pedaco "quase preto" (que nao seja cenario) com
; pelo menos LarguraBola px. Guarda o meio dele em BolaX (x da foto) e BolaY (altura 1080p).
DetectarBola() {
    global
    local k, i, run, larg, melhor, idx, escuro, base, bits, px
    FotografarCamera(Banda)
    BolaX := -1, BolaY := -1, melhor := 0, idx := 0, bits := Banda.bits
    Loop, % BandaLinhas
    {
        k := A_Index - 1, run := 0
        base := Round(k * BandaPasso * S) * Banda.w
        Loop, % BandaNX + 1               ; +1 pra fechar o pedaco no fim da linha
        {
            i := A_Index - 1
            escuro := false
            if (i < BandaNX) {
                idx++
                if (Fundo[idx] < 0.7) {   ; so olha o que NAO e cenario
                    px := NumGet(bits + (base + i * 3) * 4, 0, "UInt")
                    escuro := (((px >> 16) & 0xFF) <= EscuroBola && ((px >> 8) & 0xFF) <= EscuroBola && (px & 0xFF) <= EscuroBola)
                }
            }
            if (escuro)
                run++
            else {
                larg := run * 3
                if (larg >= LarguraBola * S && larg > melhor)   ; a linha onde ela e mais larga = o meio dela
                    melhor := larg, BolaX := (i - 1 - (run - 1) / 2) * 3, BolaY := BandaY1 + k * BandaPasso
                run := 0
            }
        }
    }
    return (BolaX >= 0)
}

; Chamado no momento do 1o parry.
IniciarRetorno() {
    global
    Ret := "SAIDA", RetT0 := Agora(), RetObs := [], RetPrevX := -1
    RetQuedaT := RetT0 + (TempoVooCurto + TempoVooLongo) / 2   ; mais ou menos quando cai
    RetVisto := 0, RetAlvoX := -1, DescObs := [], RetViuEmCima := false, RetContatoT := 0
    DescCs := [], DescMaxY := 0
}

; Chamado a cada foto enquanto a bola ta voltando. Devolve true se apertou o 2o parry.
AcompanharRetorno() {
    global
    local agora, achou, n, vx, tAperto, tc

    agora := Agora()
    achou := DetectarBola()

    if (Ret = "SAIDA") {                         ; --- a bola ta subindo: pra que lado? ---
        if (achou) {
            n := RetObs.Length()
            ; so conta se ela SUBIU desde a ultima foto. Parado no mesmo lugar ou descendo =
            ; outra coisa (no seu teste: um rastro parado la em cima) -> recomeca a lista
            if (n && !(BolaY < RetObs[n][3] || (BolaY = RetObs[n][3] && Abs(BolaX - RetObs[n][2]) >= 6)))
                RetObs := []
            RetObs.Push([agora, BolaX, BolaY]), RetVisto := agora
            n := RetObs.Length()
            ; viu subir por 80ms ou mais: mede a velocidade de lado e preve onde cai
            if (n >= 2 && agora - RetObs[1][1] >= 80 && RetObs[n][3] < RetObs[1][3]) {
                vx := (BolaX - RetObs[1][2]) * 1000 / (agora - RetObs[1][1])   ; px por segundo
                ; onde ta agora + o quanto ela ainda anda de lado ate cair
                RetPrevX := Max(TrilhoE, Min(TrilhoD, BolaX + FatorDesvio * vx * (RetQuedaT - agora) / 1000))
                RetAlvoX := RetPrevX              ; ja comeca a levar a barra pra la
            }
        }
        ; sumiu da faixa (subiu) ou passou 0,7s: vai pro VOO
        if ((RetVisto && agora - RetVisto > 100 && RetPrevX >= 0) || agora - RetT0 > 700) {
            if (RetPrevX < 0)                     ; nao conseguiu ver ela subir: chuta o meio
                RetPrevX := (TrilhoE + TrilhoD) / 2
            RetAlvoX := RetPrevX, Ret := "VOO", RetObs := []
        }
    } else if (achou && agora - RetT0 > 900) {
        ; --- VOO: a bola apareceu de novo na faixa. Ta descendo? ---
        RetViuEmCima := true
        n := DescObs.Length()
        ; mesma bola? (perto, na foto seguida, e sem SUBIR mais que 1 linha: a altura "treme")
        if (n && (BolaY < DescMaxY - 20 || Abs(BolaX - DescObs[n][2]) >= 80 || agora - DescObs[n][1] >= 120))
            DescObs := [], DescCs := [], DescMaxY := 0
        DescObs.Push([agora, BolaX, BolaY])
        if (BolaY > DescMaxY) {                      ; chegou numa linha nova, mais baixa
            DescMaxY := BolaY
            ; a altura 600 e as de 780 pra baixo "travam" nas pontas da faixa: so vale de 620 a 760
            if (BolaY >= 620 && BolaY <= 760) {
                tc := agora + DescidaD0 - (BolaY - 620) * DescidaK   ; palpite: hora que ela encosta
                if (tc - RetT0 >= 1000)                              ; (antes disso nao faz sentido)
                    DescCs.Push(tc)
            }
        }
        if (DescMaxY >= 640)
            RetAlvoX := BolaX                        ; ta descendo mesmo: leva a barra pra baixo dela
        if (DescCs.Length())
            RetContatoT := Mediana(DescCs)           ; o palpite do meio (ignora um ou outro errado)
    }

    ; --- hora de apertar? ---
    if (RetContatoT)
        tAperto := RetContatoT - AntecedenciaParry2                     ; viu descer: pela conta
    else
        tAperto := RetT0 + (RetViuEmCima ? TempoVooLongo : TempoVooCurto)   ; plano B: relogio
    if (agora >= tAperto - EsperaFina) {
        while (Agora() < tAperto)                ; falta menos de 1 foto: espera o ms certinho
            DllCall("Sleep", "UInt", 1)
        return ApertarParry2()
    }
    return false
}

ApertarParry2() {
    global
    Send, {%TeclaParry%}
    Parries2++, UltimoParryT := A_TickCount
    Ret := "", RetAlvoX := -1
    return true
}


; ============================================================
;  FOTOS DE FLAGRANTE (PASSO 5.2)
; ============================================================
; Depois de um parry, tira fotos da area do minigame (com um pedaco do ceu, pra ver o
; projetil voltando) e salva como .bmp. O nome da foto tem o "ms" do minigame, o mesmo
; do FischMacro_log2.csv, pra eu juntar a foto com os numeros do gravador.

ComecarFlagrante(nome, de, ate) {
    global
    local cx, cy, cw, ch
    FlagN++
    FlagPasta := A_ScriptDir "\FischMacro_flagrantes\" nome "_" FlagN "_" A_Hour A_Min A_Sec
    FileCreateDir, %FlagPasta%
    if (!FlagDC) {                               ; primeira vez: prepara a "camera" grande
        ClientRect(RobloxID, cx, cy, cw, ch)
        FlagW := Round(960 * S), FlagH := Round(450 * S)          ; 960x450 numa tela 1080p
        FlagX := Round(cx + cw / 2 - 480 * S)                      ; centralizada no minigame
        FlagY := Round(cy + ch - (1080 - 560) * S)                 ; da altura 560 (cutelo/ceu) ate 1010
        CriarCameraFlagrante(FlagW, FlagH)
    }
    FlagAte := A_TickCount + ate, FlagDe := de, FlagUltima := 0, FlagFoto := 0, FlagT0 := A_TickCount
}

; Igual a CapturaIniciar, mas pra "camera" grande do flagrante.
CriarCameraFlagrante(w, h) {
    global FlagDC, FlagBMP, FlagBits
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    FlagDC := DllCall("CreateCompatibleDC", "Ptr", hdcTela, "Ptr")
    VarSetCapacity(bi, 40, 0)
    NumPut(40, bi, 0, "UInt"), NumPut(w, bi, 4, "Int"), NumPut(-h, bi, 8, "Int")
    NumPut(1, bi, 12, "UShort"), NumPut(32, bi, 14, "UShort")
    FlagBMP := DllCall("CreateDIBSection", "Ptr", FlagDC, "Ptr", &bi, "UInt", 0
        , "Ptr*", FlagBits, "Ptr", 0, "UInt", 0, "Ptr")
    DllCall("SelectObject", "Ptr", FlagDC, "Ptr", FlagBMP, "Ptr")
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
}

; Chamada a cada volta do loop: se ja passou o intervalo, tira e salva uma foto.
TalvezFotoFlagrante() {
    global
    local hdcTela, arq
    if (A_TickCount > FlagAte) {                 ; acabou o tempo do flagrante
        FlagAte := 0
        return
    }
    if (A_TickCount - FlagT0 < FlagDe)
        return                                   ; ainda nao chegou a hora do 2o parry
    if (FlagUltima && A_TickCount - FlagUltima < FlagranteIntervalo)
        return                                   ; ainda nao deu o intervalo
    FlagUltima := A_TickCount, FlagFoto++
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    DllCall("gdi32\BitBlt", "Ptr", FlagDC, "Int", 0, "Int", 0, "Int", FlagW, "Int", FlagH
        , "Ptr", hdcTela, "Int", FlagX, "Int", FlagY, "UInt", 0x00CC0020)
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
    arq := FlagPasta "\foto_" SubStr("000" FlagFoto, -2) "_" Round(Agora() - LogT0) "ms.bmp"
    SalvarBMP(arq, FlagBits, FlagW, FlagH)
}

; Salva os pixels da memoria como um arquivo .bmp (cabecalho de 54 bytes + os pixels).
SalvarBMP(arquivo, pBits, w, h) {
    tam := w * h * 4                             ; 4 bytes por pixel (azul, verde, vermelho, sobra)
    f := FileOpen(arquivo, "w")
    if (!f)
        return
    VarSetCapacity(cab, 54, 0)
    NumPut(0x4D42, cab, 0, "UShort")             ; "BM" = "sou um bitmap"
    NumPut(54 + tam, cab, 2, "UInt")             ; tamanho do arquivo
    NumPut(54, cab, 10, "UInt")                  ; os pixels comecam no byte 54
    NumPut(40, cab, 14, "UInt")                  ; tamanho da 2a parte do cabecalho
    NumPut(w, cab, 18, "Int")                    ; largura
    NumPut(-h, cab, 22, "Int")                   ; altura (negativa = de cima pra baixo)
    NumPut(1, cab, 26, "UShort")                 ; 1 plano
    NumPut(32, cab, 28, "UShort")                ; 32 bits por pixel
    NumPut(tam, cab, 34, "UInt")                 ; tamanho dos pixels
    f.RawWrite(cab, 54)
    f.RawWrite(pBits + 0, tam)
    f.Close()
}


; ============================================================
;  GRAVADOR (PASSO 5)
; ============================================================
; Cada foto do minigame vira uma linha de texto separada por virgulas (formato CSV,
; abre no Excel). Junta tudo na memoria e so escreve no arquivo no fim do minigame,
; pra nao deixar o loop lento escrevendo no disco 60x por segundo.
GravarLinha(apertouParry) {
    global
    local caixa, peixeDentro
    caixa := (CaixaE >= 0) ? CaixaE "," CaixaD : ","
    LogBuf .= LogN "," Round(Agora() - LogT0) "," (MinigameOn ? 1 : 0) "," BarraE "," BarraD
        . "," Round(PeixeX, 1) "," Round(Alvo, 1) "," (Segurando ? 1 : 0) "," Round(VelBarra)
        . "," caixa "," Round(Acesa1 * 100) "," Round(Acesa2 * 100) "," (CaixaAcesa ? 1 : 0)
        . "," (apertouParry ? apertouParry : 0) "," Round(PrevistaLog, 1) "," BarraLarg
        . "," (Ret = "" ? "-" : Ret) "," Round(BolaX) "," BolaY "," Round(RetAlvoX)
        . "," (RetContatoT ? Round(RetContatoT - LogT0) : -1) "," (RetViuEmCima ? 1 : 0)
        . "," (SJAtivo ? 1 : 0) "," Round(SJX) "`n"
}

SalvarLog() {
    global LogBuf, ArquivoLog
    if (!FileExist(ArquivoLog))         ; arquivo novo: escreve o cabecalho (nome das colunas)
        FileAppend, % "minigame,ms,minigame_visivel,barra_esq,barra_dir,peixe,alvo,segurando,"
            . "velocidade,caixa_esq,caixa_dir,acesa1,acesa2,caixa_acesa,apertou_parry,prevista,largura,"
            . "retorno,bola_x,bola_y,alvo_retorno,contato_previsto,viu_em_cima,sj_na_tela,sj_x`n", %ArquivoLog%
    FileAppend, %LogBuf%, %ArquivoLog%
    LogBuf := ""
}

; Solta o clique do minigame (se estiver segurando).
SoltarClique() {
    global Segurando, Cliques
    if (Segurando) {
        Send, {LButton up}
        Segurando := false
        Cliques.Push([Agora(), false])
    }
}


; ============================================================
;  MARCADORES (risquinhos coloridos por cima do jogo)
; ============================================================

CriarMarcadores() {
    global
    local nome, cor
    for nome, cor in {"MBarra": "0078FF", "MPeixe": "FF2828", "MCaixa": "FFD700", "MSJ": "FF00FF"} {
        ; sempre por cima, sem borda, fora da barra de tarefas, e o clique "atravessa"
        Gui, %nome%:New, +AlwaysOnTop -Caption +ToolWindow +E0x20 +LastFound
        Gui, %nome%:Color, %cor%
        WinSet, Transparent, 210            ; um pouco transparente
    }
    MarcaUlt := {}, CaixaVerde := false
}

; Mostra/move um marcador. So mexe se andou 3px ou mais (mover janela toda hora pesa).
Marcador(nome, x, y, w, h) {
    global MarcaUlt
    u := MarcaUlt[nome]                        ; ultima posicao [x, y, largura, altura]
    if (IsObject(u) && Abs(u[1] - x) < 3 && Abs(u[2] - y) < 3 && Abs(u[3] - w) < 3 && Abs(u[4] - h) < 3)
        return
    MarcaUlt[nome] := [x, y, w, h]
    Gui, %nome%:Show, NA x%x% y%y% w%w% h%h%   ; NA = mostra sem roubar o foco do Roblox
}

Esconder(nome) {
    global MarcaUlt
    if (!IsObject(MarcaUlt[nome]))             ; ja ta escondido
        return
    MarcaUlt[nome] := ""
    Gui, %nome%:Hide
}

EsconderMarcadores() {
    Esconder("MBarra"), Esconder("MPeixe"), Esconder("MCaixa"), Esconder("MSJ")
}


; ============================================================
;  FUNCOES DE AJUDA
; ============================================================

; Procura a janela do Roblox. Devolve o numero dela, ou 0 se nao achar.
AcharRoblox() {
    global RobloxID
    RobloxID := WinExist("ahk_exe RobloxPlayerBeta.exe")   ; jeito 1: pelo nome do programa
    if (!RobloxID) {
        SetTitleMatchMode, 3                                ; 3 = titulo exatamente igual
        RobloxID := WinExist("Roblox")                      ; jeito 2: pelo titulo da janela
        SetTitleMatchMode, 1                                ; volta pro padrao
    }
    return RobloxID
}

; Area do jogo dentro da janela (sem a borda e a barra de titulo), em pixels da tela.
ClientRect(hwnd, ByRef x, ByRef y, ByRef w, ByRef h) {
    VarSetCapacity(rc, 16, 0)
    DllCall("GetClientRect", "Ptr", hwnd, "Ptr", &rc)
    w := NumGet(rc, 8, "Int"), h := NumGet(rc, 12, "Int")
    VarSetCapacity(pt, 8, 0)                        ; ponto (0,0) da area do jogo...
    DllCall("ClientToScreen", "Ptr", hwnd, "Ptr", &pt)
    x := NumGet(pt, 0, "Int"), y := NumGet(pt, 4, "Int")   ; ...convertido pra posicao na tela
}

; Relogio de alta precisao, em milissegundos (o A_TickCount so anda de 15 em 15ms).
Agora() {
    static freq := 0
    if (!freq)
        DllCall("QueryPerformanceFrequency", "Int64*", freq)   ; quantos "tiques" por segundo
    DllCall("QueryPerformanceCounter", "Int64*", t)            ; tiques desde que o PC ligou
    return t * 1000 / freq
}

; Solta tudo que o macro pode ter deixado apertado.
SoltarTudo() {
    global Segurando, TeclaParry
    Segurando := false
    Send, {LButton up}   ; clique esquerdo (segura a barra no minigame)
    Send, {RButton up}   ; clique direito
    Send, {Shift up}     ; Shift (uma das teclas de parry da Oppressor)
    if (TeclaParry != "RButton" && TeclaParry != "Shift")
        Send, {%TeclaParry% up}   ; a tecla especial escolhida no painel
}

; Roda sozinho quando o script fecha (F3, F2 ou fechando pelo icone).
AoFechar(motivo, codigo) {
    SoltarTudo()
    DllCall("Winmm\timeEndPeriod", "UInt", 1)
}

; Mostra o status no painel principal e, depois de clicar em Iniciar, no PAINELZINHO do
; canto da tela (longe da barra do minigame), com as teclas e as estatisticas da sessao.
Status(texto) {
    global Armado
    static ultTexto := ""
    if (texto != ultTexto) {
        ultTexto := texto
        GuiControl, Painel:, CtlStatus, % TextoSessao() "`n" texto   ; o texto no painel principal
    }
    if (Armado)
        MiniAtualizar(texto)                    ; PASSO 13: painelzinho novo do canto
    else
        MiniEsconder()                          ; sem painelzinho: so o painel principal
}

; O texto do painelzinho do canto.
TextoPainelzinho(texto) {
    global Rodando, Vara, TeclaLigar, TeclaRecarregar, TeclaFechar, TeclaMarcas, TeclaPainel
    return "FischMacro  -  " (Rodando ? "RODANDO" : "PARADO") "  -  vara: " Vara "`n"
        . TeclaLigar " " (Rodando ? "para" : "comeca") "  |  " TeclaRecarregar " recarrega  |  "
        . TeclaFechar " fecha  |  " TeclaMarcas " marcadores  |  " TeclaPainel " volta pro painel`n"
        . TextoSessao() "`n"
        . "------------------------------------------------------------`n" texto
}

; Estatisticas da sessao (so conta o tempo com o macro rodando).
TextoSessao() {
    global Minigames, Parries, Parries2, SJs, Lancamentos, Vara, TotensUsados
    ms := SessaoAtualMs()
    mins := ms // 60000
    t := "Sessao: " (mins >= 60 ? (mins // 60) "h" Mod(mins, 60) "min" : mins "min")
        . " | peixes: " Minigames
    if (ms >= 60000)
        t .= " (" Round(Minigames * 3600000 / ms) " por hora)"
    t .= " | lancou: " Lancamentos
    if (Vara = "Oppressor")
        t .= " | parries: " Parries " + " Parries2
    else
        t .= " | Soul Judgement: " SJs
    if (TotensUsados)
        t .= " | totens: " TotensUsados
    return t
}

; Tempo rodando nessa sessao (ms), contando o pedaco de agora se estiver rodando.
SessaoAtualMs() {
    global SessaoMs, RodandoDesde
    return SessaoMs + (RodandoDesde ? A_TickCount - RodandoDesde : 0)
}

; O macro parou: soma o tempo que ficou rodando.
MarcarParado() {
    global SessaoMs, RodandoDesde
    if (RodandoDesde)
        SessaoMs += A_TickCount - RodandoDesde, RodandoDesde := 0
}

; Clicou em Iniciar: o painel principal some e aparece o painelzinho no canto.
; Ai e so apertar F1 no jogo pra comecar.
Armar() {
    global Armado, TeclaLigar, RobloxID
    Armado := true
    Gui, Painel:Hide
    Status("Parado. Aperta " TeclaLigar " no jogo pra comecar.")
    if (RobloxID)
        WinActivate, ahk_id %RobloxID%
}

; ============================================================
;  EXTRAS (PASSO 10): VIGIA E DISCORD
; ============================================================

; Chamado quando um lancamento acaba sem peixe (30s sem morder). Muitos seguidos = algo
; errado (vara guardada, desconectou, inventario cheio...): confere a vara, avisa e, se
; continuar, para o macro pra nao ficar horas "pescando" no vazio.
Vigia() {
    global
    local mins
    SemPeixeSeguidos++
    mins := Round(SemPeixeSeguidos * TempoMaxEspera / 60000, 1)
    if (SemPeixeSeguidos >= VigiaParar) {
        Rodando := false, MotivoParada := "vigia"   ; o loop para sozinho na proxima volta
        MarcarParado()
        Anotar("vigia: " SemPeixeSeguidos " lancamentos sem peixe - parei")
        Avisar("PAREI: " mins " min sem pegar peixe (" SemPeixeSeguidos " lancamentos). Da uma olhada no PC. " TextoSessao())
        return
    }
    if (Mod(SemPeixeSeguidos, VigiaConferir) = 0) {
        Status("Vigia: " SemPeixeSeguidos " lancamentos sem peixe - guardando e puxando a vara...")
        Anotar("vigia: " SemPeixeSeguidos " sem peixe - guarda e puxa a vara")
        ReequiparVara()
    }
    if (SemPeixeSeguidos = VigiaAvisar)
        Avisar("ATENCAO: " mins " min sem pegar peixe. Ja conferi a vara e continuo tentando.")
}

; Aviso no Discord (so se a opcao de avisos tiver ligada).
Avisar(texto) {
    global DiscordAvisos
    if (DiscordAvisos)
        EnviarDiscord(texto)
}

; Manda uma mensagem pro webhook do Discord. Nao trava o macro (manda "por fora").
; esperar = true: espera a resposta (so no botao Testar) e devolve o codigo (204 = deu certo).
EnviarDiscord(texto, esperar := false) {
    global DiscordURL, DiscordPendentes
    if (DiscordURL = "" || !InStr(DiscordURL, "discord"))
        return "sem link"
    corpo := "{""content"": """ JsonTexto("**FischMacro** - " texto) """}"
    try {
        req := ComObjCreate("WinHttp.WinHttpRequest.5.1")
        req.Open("POST", DiscordURL, true)       ; true = nao espera (o macro continua jogando)
        req.SetRequestHeader("Content-Type", "application/json")
        req.Send(corpo)
        if (esperar) {
            req.WaitForResponse(8)
            return req.Status
        }
        DiscordPendentes.Push(req)               ; guarda ate terminar de enviar
        if (DiscordPendentes.Length() > 10)
            DiscordPendentes.RemoveAt(1)
    } catch {
        return "erro"
    }
    return "enviando"
}

; Prepara o texto pro formato do Discord (JSON): barras, aspas e quebras de linha.
JsonTexto(s) {
    s := StrReplace(s, "\", "\\")
    s := StrReplace(s, """", "\""")
    s := StrReplace(s, "`r", "")
    s := StrReplace(s, "`n", "\n")
    s := StrReplace(s, "`t", " ")
    return s
}

; "30 min" -> 30, "2 horas" -> 120, "Nunca" -> 0 (pras listas do painel).
MinutosDoTexto(txt) {
    n := SubStr(txt, 1, InStr(txt " ", " ") - 1)   ; o numero do comeco ("30 min" -> "30")
    if n is not integer                             ; "Nunca" (ou vazio) -> 0
        return 0
    return InStr(txt, "hora") ? n * 60 : n + 0
}

; O contrario: 30 -> "30 min", 120 -> "2 horas", 60 -> "1 hora", 0 -> "Nunca".
TextoDosMinutos(m) {
    if (!m)
        return "Nunca"
    if (Mod(m, 60) = 0)
        return (m // 60) ((m = 60) ? " hora" : " horas")
    return m " min"
}

; Jeito antigo (passo 9), sem olhar: aperta o slot de troca e depois o da vara.
; So e usado quando o macro nao consegue ver a hotbar.
EquiparVara() {
    global SlotTroca, SlotVara
    Status("Conferindo a vara: aperta " SlotTroca " e depois " SlotVara "...")
    Send, {%SlotTroca%}
    Sleep, 400
    Send, {%SlotVara%}
    Sleep, 700                                 ; tempo da animacao de puxar a vara
}


; ============================================================
;  VARA NA MAO (PASSO 11)
; ============================================================
; O Fisch desenha uma MOLDURA BRANCA em volta do slot da hotbar que ta na mao. O macro tira
; uma foto da hotbar e procura essa moldura: assim ele SABE se a vara ta na mao, em vez de
; apertar teclas no escuro (apertar o slot da vara com ela ja na mao GUARDA a vara).

; Procura o slot com moldura branca. Devolve o x do meio dele (na tela) ou -1 (nada na mao,
; ou a hotbar nao ta aparecendo agora).
SlotNaMao() {
    global HotbarCam, S, HB_Y0, HB_TopoMin, HB_TopoMax
    cam := HotbarCam
    if (!IsObject(cam))
        return -1
    FotografarCamera(cam)
    bits := cam.bits, larg := cam.w, alt := cam.h
    lmin := Round(52 * S), lmax := Round(84 * S)      ; tamanho de um slot (na sua tela: 66px)
    y := Round((HB_TopoMin - HB_Y0) * S), yFim := Round((HB_TopoMax - HB_Y0) * S)
    while (y <= yFim) {
        lin := bits + y * larg * 4
        x := 0
        while (x < larg) {
            if (!Branco(NumGet(lin + x * 4, "UInt"))) {
                x += 4                                ; pula de 4 em 4 (a moldura tem 66px)
                continue
            }
            xi := x, xf := x                          ; achou branco: ve onde a linha comeca e termina
            while (xi > 0 && Branco(NumGet(lin + (xi - 1) * 4, "UInt")))
                xi--
            while (xf < larg - 1 && Branco(NumGet(lin + (xf + 1) * 4, "UInt")))
                xf++
            x := xf + 4
            comp := xf - xi + 1
            if (comp < lmin || comp > lmax)           ; curta (texto) ou comprida (cenario claro)
                continue
            if (MolduraConfere(bits, larg, alt, xi, xf, y))
                return cam.x + (xi + xf) // 2
        }
        y++
    }
    return -1
}

; Pixel quase branco? (a moldura e branca pura; a estrela de favorito e amarela e nao conta)
Branco(p) {
    return ((p >> 16) & 255) >= 215 && ((p >> 8) & 255) >= 215 && (p & 255) >= 215
}

; Confere se a linha branca e mesmo a moldura de um slot: tem a linha de baixo (o slot e
; quadrado), a lateral esquerda e o miolo escuro. Assim um texto ou um cenario claro nao enganam.
MolduraConfere(bits, larg, alt, xi, xf, y) {
    comp := xf - xi + 1
    achou := false
    dy := comp - 3
    while (dy <= comp + 4 && !achou) {                ; linha de baixo
        yy := y + dy
        if (yy < alt && FracaoBranca(bits + yy * larg * 4, xi + 3, xf - 3, 2) >= 0.75)
            achou := true
        dy++
    }
    if (!achou)
        return false
    if (!LateralBranca(bits, larg, alt, [xi - 1, xi], y, comp))      ; lateral esquerda
        return false
    if (!LateralBranca(bits, larg, alt, [xf, xf + 1], y, comp))      ; lateral direita
        return false
    ; miolo escuro: uma grade de 5x7 pontos dentro do slot. No slot de verdade ~80-90% sao
    ; escuros; num fundo claro com texto escuro (o que enganava em Atlantis) so ~10%.
    n := 0, escuros := 0
    Loop, 5 {
        lin := bits + (y + comp * A_Index // 6) * larg * 4
        Loop, 7 {
            p := NumGet(lin + (xi + comp * A_Index // 8) * 4, "UInt")
            n++, escuros += (Max((p >> 16) & 255, (p >> 8) & 255, p & 255) < 160)
        }
    }
    return (escuros / n >= 0.55)
}

; A borda do lado ta branca? (testa as colunas da lista; basta uma estar 75% branca)
LateralBranca(bits, larg, alt, colunas, y, comp) {
    for i, col in colunas {
        if (col < 0 || col >= larg)
            continue
        n := 0, b := 0, yy := y + 4
        while (yy <= y + comp - 4 && yy < alt) {
            n++, b += Branco(NumGet(bits + (yy * larg + col) * 4, "UInt"))
            yy += 2
        }
        if (n && b / n >= 0.75)
            return true
    }
    return false
}

; Quantos % dos pixels de um pedaco de linha sao brancos (olhando 1 a cada "passo").
FracaoBranca(lin, xa, xb, passo) {
    n := 0, b := 0, x := xa
    while (x <= xb) {
        n++, b += Branco(NumGet(lin + x * 4, "UInt"))
        x += passo
    }
    return n ? b / n : 0
}

; PASSO 11.1: durante a espera, de 300 em 300ms: tem OUTRO item na mao (moldura longe da vara)?
OutroItemNaMao() {
    global ConferirVara, HotbarDesistiu, VaraX, S, UltimaOlhadaHB
    if (!ConferirVara || HotbarDesistiu || VaraX < 0 || A_TickCount - UltimaOlhadaHB < 300)
        return false
    UltimaOlhadaHB := A_TickCount
    x := SlotNaMao()
    return (x >= 0 && Abs(x - VaraX) > 15 * S)
}

; Igual o SlotNaMao, mas se nao achar tenta mais algumas vezes (a hotbar pode estar voltando
; pra tela depois do minigame ou de uma animacao).
SlotNaMaoPaciente(tentativas := 4) {
    Loop, %tentativas% {
        x := SlotNaMao()
        if (x >= 0 || A_Index = tentativas)
            return x
        Sleep, 200
    }
}

; Aperta um numero da hotbar.
ApertarSlot(n) {
    Send, {%n%}
    Sleep, 300
}

; Garante que a VARA ta na mao:
; - moldura no slot da vara -> ja ta na mao, nao aperta nada;
; - senao -> aperta o slot da vara e confere de novo.
; Na 1a vez o macro nao sabe qual slot e a vara: aperta o de troca e depois o da vara (igual
; o passo 9) e grava onde a moldura apareceu (VaraX). Devolve true se VIU a vara na mao.
GarantirVara() {
    global
    local x, apertouTroca
    if (HotbarDesistiu) {                             ; tinha perdido a hotbar de vista:
        x := SlotNaMao()                              ; so olha (sem apertar nada)
        if (x < 0)
            return false
        HotbarDesistiu := false, CegaSeguidas := 0, VaraX := -1   ; voltou! reaprende onde fica a vara
        Anotar("voltei a ver a hotbar - conferindo a vara de novo")
    }
    x := SlotNaMaoPaciente(12)                        ; ate ~3s: depois do peixe algum aviso pode cobrir a hotbar
    if (x >= 0 && VaraX >= 0 && Abs(x - VaraX) <= 15 * S) {
        VaraVista := true, CegaSeguidas := 0
        return true                                   ; ja ta na mao: segue o jogo
    }
    Status("Conferindo a vara na hotbar...")
    Anotar("vara: " (x < 0 ? "nenhum item na mao" : (VaraX < 0 ? "conferindo (1a vez)" : "outro item na mao")))
    apertouTroca := false
    if (x >= 0 && VaraX < 0 && !TrocaVazia) {        ; tem algo na mao e nao sei se e a vara:
        ApertarSlot(SlotTroca)                        ; troca pra outro item antes
        apertouTroca := true
    }
    Loop, 2 {
        ApertarSlot(SlotVara)
        x := SlotNaMaoPaciente(3)
        if (x >= 0) {
            if (apertouTroca && A_Index = 2) {        ; o 1o aperto guardou a vara = slot de troca vazio
                TrocaVazia := true
                Anotar("o slot de troca (" SlotTroca ") parece vazio - nao uso mais ele")
            }
            VaraX := x, VaraVista := true, CegaSeguidas := 0
            Anotar("vara na mao (slot em x=" x ")")
            Sleep, 1500                               ; animacao de puxar a vara (clicar antes disso nao lanca)
            return true
        }
    }
    ; nao viu moldura nenhuma (hotbar escondida?): faz do jeito antigo e segue
    VaraVista := false, VaraCega++, CegaSeguidas++
    Anotar("nao achei a moldura da hotbar - troca e vara sem olhar")
    if (!TrocaVazia)
        EquiparVara()
    if (CegaSeguidas >= 2) {                          ; 2 vezes seguidas sem ver: nao fica apertando a toa
        HotbarDesistiu := true
        Anotar("nao consigo ver a hotbar - nessa rodada so confiro a vara do jeito antigo")
    }
    return false
}

; Vigia: guarda a vara e puxa de novo (destrava se ela "bugou" sem pescar nada).
ReequiparVara() {
    global
    if (HotbarDesistiu) {                             ; sem ver a hotbar: jeito antigo
        EquiparVara()
        return
    }
    ApertarSlot(TrocaVazia ? SlotVara : SlotTroca)
    GarantirVara()
}

; Diario: anota o que o macro fez, com a hora, no FischMacro_diario.txt (so com o log ligado).
; Se algo der errado (ex.: parou de lancar), da pra ver o que aconteceu antes.
Anotar(texto) {
    global GravarLog, ArquivoDiario
    if (!GravarLog)
        return
    FormatTime, hora, , dd/MM HH:mm:ss
    FileAppend, % hora "  " texto "`r`n", %ArquivoDiario%
}


; ============================================================
;  TOTENS (PASSO 12)
; ============================================================
; O canto de baixo a direita (logo em cima do "Level") tem uma fileira de icones. Da direita
; pra esquerda: estacao, HORA (sol ou lua), clima e os eventos em VERDE (a aurora e o
; zigue-zague verde). Entre um peixe e outro o macro le esse canto:
;   - DIA, com o Sundial ligado  -> usa o Sundial (vira noite)
;   - NOITE sem aurora, com a Aurora ligada -> usa a Aurora
; Pra nao gastar totem por engano, so age se ler a MESMA coisa 2 vezes seguidas.
; Se apertar o slot do totem e a vara continuar na mao, o slot ta vazio: o totem acabou.

; Prepara a "camera" do canto (x 1590-1910, y 860-1015 numa tela 1080p). Devolve a escala.
HudPrepararCamera() {
    global HudCam, HudCamTam, RobloxID
    ClientRect(RobloxID, cx, cy, cw, ch)
    esc := ch / 1080
    tam := cx "," cy "," cw "," ch
    if (IsObject(HudCam) && HudCamTam = tam)
        return esc
    if (IsObject(HudCam))
        ApagarCamera(HudCam)
    HudCam := NovaCamera(Round(320 * esc) + 1, Round(155 * esc) + 1)
    HudCam.x := Round(cx + cw - (1920 - 1590) * esc), HudCam.y := Round(cy + ch - (1080 - 860) * esc)
    HudCamTam := tam
    return esc
}

; Le o canto. Preenche HudHora ("dia", "noite" ou "" = nao deu pra saber) e HudAurora
; (1 = tem aurora, 0 = nao tem, "" = nao deu pra saber). Devolve true se achou o canto.
LerHUD() {
    global HudCam, HudHora, HudAurora, HudInfo, RobloxID
    HudHora := "", HudAurora := "", HudInfo := ""
    if (!RobloxID || !WinExist("ahk_id " RobloxID))
        return false
    esc := HudPrepararCamera()
    FotografarCamera(HudCam)
    bits := HudCam.bits, larg := HudCam.w, alt := HudCam.h
    ; 1) topo do texto "Level" (amarelo): os icones ficam logo em cima dele. Procura de BAIXO
    ;    pra cima (o "Level" e o texto amarelo mais de baixo; algum aviso amarelo em cima nao engana)
    yl := -1, fundo := -1, y := alt - 1, yMin := Round(20 * esc), xIni := Round(110 * esc), buraco := 0
    while (y >= yMin) {
        lin := bits + y * larg * 4, c := 0, x := xIni
        while (x < larg) {
            p := NumGet(lin + x * 4, "UInt")
            r := (p >> 16) & 255, g := (p >> 8) & 255, b := p & 255
            if (r >= 220 && g >= 180 && g <= 240 && b >= 100 && b <= 200 && r - b >= 50)
                c++
            x += 2
        }
        if (c >= 5) {
            yl := y, buraco := 0                       ; ainda dentro do texto: o topo sobe
            if (fundo < 0)
                fundo := y
        } else if (fundo >= 0 && ++buraco > Round(3 * esc))
            break                                      ; passou do topo do texto
        y--
    }
    if (yl < 0) {
        HudInfo := "nao achei o canto (minigame ou menu na frente?)"
        return false
    }
    ya := Max(0, yl - Round(56 * esc)), yb := yl - Round(12 * esc)
    ; 2) HORA: o icone entre as colunas 1826 e 1868. Sol = largo e simetrico (com os raios);
    ;    lua = estreita e torta pra um lado
    xa := Round(236 * esc), xb := Round(278 * esc)
    n := 0, mnx := 99999, mxx := -1, y := ya
    while (y <= yb) {
        lin := bits + y * larg * 4, x := xa
        while (x <= xb) {
            if (HudBranco(NumGet(lin + x * 4, "UInt"))) {
                n++
                if (x < mnx)
                    mnx := x
                if (x > mxx)
                    mxx := x
            }
            x++
        }
        y++
    }
    HudInfo := "pontos=" n
    if (n >= 35 * esc * esc && n <= 450 * esc * esc) {
        w := mxx - mnx + 1, meio := (mnx + mxx) / 2, esq := 0, dir := 0, y := ya
        while (y <= yb) {
            lin := bits + y * larg * 4, x := mnx
            while (x <= mxx) {
                if (HudBranco(NumGet(lin + x * 4, "UInt"))) {
                    if (x < meio)
                        esq++
                    else if (x > meio)
                        dir++
                }
                x++
            }
            y++
        }
        lr := esq / Max(dir, 1)
        HudInfo .= " largura=" w " lados=" Round(lr, 2)
        if (w >= 28 * esc && lr >= 0.7 && lr <= 1.4)
            HudHora := "dia"
        else if (w >= 13 * esc && w <= 25 * esc && (lr < 0.75 || lr > 1.35))
            HudHora := "noite"
    }
    ; 3) AURORA: um icone verde com 2 faixas (zigue-zague), entre as colunas 1600 e 1826
    HudAurora := 0
    colg := {}, x := Round(10 * esc)
    while (x < xa) {
        c := 0, y := ya
        while (y <= yb) {
            c += HudVerde(NumGet(bits + (y * larg + x) * 4, "UInt"))
            y++
        }
        colg[x] := c
        x++
    }
    x := xa - 1, xFim := Round(10 * esc)
    while (x >= xFim) {
        if (!colg[x]) {
            x--
            continue
        }
        xe := x, vazio := 0
        while (x >= xFim && vazio < 5) {
            vazio := colg[x] ? 0 : vazio + 1
            x--
        }
        xs := x + vazio + 1, w := xe - xs + 1
        if (w >= 20 * esc && w <= 38 * esc) {
            faixas := 0, antes := false, tot := 0, y := ya
            while (y <= yb) {
                linha := 0, xx := xs
                while (xx <= xe) {
                    linha += HudVerde(NumGet(bits + (y * larg + xx) * 4, "UInt"))
                    xx++
                }
                tot += linha
                if (linha && !antes)
                    faixas++
                antes := (linha > 0)
                y++
            }
            if (faixas = 2 && tot >= 60 * esc * esc)
                HudAurora := 1
        }
    }
    return true
}

HudBranco(p) {
    return ((p >> 16) & 255) >= 232 && ((p >> 8) & 255) >= 232 && (p & 255) >= 232
}

HudVerde(p) {
    r := (p >> 16) & 255, g := (p >> 8) & 255, b := p & 255
    return (g >= 170 && g - r >= 50 && g - b >= 15)
}

; Le o canto 2 vezes (0,4s de intervalo). So vale se as 2 leituras derem a mesma coisa.
HudLeituraFirme() {
    global HudHora, HudAurora
    if (!LerHUD())
        return false
    h1 := HudHora, a1 := HudAurora
    Sleep, 400
    if (!LerHUD())
        return false
    return (HudHora != "" && HudHora = h1 && HudAurora = a1)
}

; Anota a leitura do canto no diario, so quando muda (pra nao encher o arquivo).
AnotarHUD(txt) {
    static ultimo := ""
    if (txt = ultimo)
        return
    ultimo := txt
    Anotar("canto do jogo: " txt)
}

; Texto da leitura, pro status e pro diario.
TextoHUD() {
    global HudHora, HudAurora
    return (HudHora = "" ? "hora: nao deu pra ver" : (HudHora = "dia" ? "DIA" : "NOITE"))
        . " | aurora no ceu: " (HudAurora = "" ? "?" : (HudAurora ? "SIM" : "nao"))
}

; Chamado entre um peixe e outro (antes de lancar): usa o totem que precisar.
CuidarTotens() {
    global
    local r
    if (!(UsarSundial || UsarAurora))
        return
    if (A_TickCount - TotemOlhadoT < TotemIntervalo)
        return
    TotemOlhadoT := A_TickCount
    if (!HudLeituraFirme()) {
        AnotarHUD("leitura incerta - " TextoHUD() " (" HudInfo ")")
        return
    }
    AnotarHUD(TextoHUD() " (" HudInfo ")")
    ; PASSO 12.2: o ultimo totem fez efeito? (Sundial: 1 min depois tem que ser noite;
    ; Aurora: 40s depois tem que ter aurora no ceu). 2 vezes seguidas sem efeito = acabou.
    if (SundialConferir && A_TickCount - SundialUsadoT >= 60000) {
        SundialConferir := false
        if (HudHora = "dia") {
            SundialSemEfeito++
            Anotar("o Sundial nao fez efeito (" SundialSemEfeito "x seguidas)")
            if (SundialSemEfeito >= 2) {
                SundialAcabou := true
                Avisar("O Sundial nao fez efeito 2x seguidas: acho que ACABOU (slot " SlotSundial "). Continuo pescando sem ele.")
            }
        } else
            SundialSemEfeito := 0
    }
    if (AuroraConferir && A_TickCount - AuroraUsadoT >= 40000) {
        AuroraConferir := false
        if (HudHora = "noite" && HudAurora = 0) {
            AuroraSemEfeito++
            Anotar("a Aurora nao fez efeito (" AuroraSemEfeito "x seguidas)")
            if (AuroraSemEfeito >= 2) {
                AuroraAcabou := true
                Avisar("A Aurora nao fez efeito 2x seguidas: acho que ACABOU (slot " SlotAurora "). Continuo pescando sem ela.")
            }
        } else if (HudAurora = 1)
            AuroraSemEfeito := 0
    }
    if (UsarSundial && !SundialAcabou && HudHora = "dia" && A_TickCount - SundialUsadoT >= SundialEspera) {
        Anotar("canto do jogo: " TextoHUD() " -> Sundial")
        r := UsarTotem("Sundial", SlotSundial)
        if (r = "ok")
            SundialUsadoT := A_TickCount, TotensUsados++, SundialConferir := true, TotemOlhadoT := A_TickCount - TotemIntervalo + 5000   ; olha de novo em 5s
        else if (r = "acabou") {
            SundialAcabou := true
            Avisar("ACABOU o Sundial Totem (slot " SlotSundial " vazio). Continuo pescando sem ele.")
        }
        return
    }
    if (UsarAurora && !AuroraAcabou && HudHora = "noite" && HudAurora = 0 && A_TickCount - AuroraUsadoT >= AuroraEspera) {
        Anotar("canto do jogo: " TextoHUD() " -> Aurora")
        r := UsarTotem("Aurora", SlotAurora)
        if (r = "ok")
            AuroraUsadoT := A_TickCount, TotensUsados++, AuroraConferir := true
        else if (r = "acabou") {
            AuroraAcabou := true
            Avisar("ACABOU o Aurora Totem (slot " SlotAurora " vazio). Continuo pescando sem ele.")
        }
    }
}

; Usa um totem: aperta o slot dele, confere que foi ELE pra mao (moldura longe da vara), clica
; pra usar e puxa a vara de volta. Devolve "ok", "acabou" (slot vazio) ou "erro".
UsarTotem(nome, slot) {
    global VaraX, S, RobloxID, HotbarDesistiu
    Status("Totem: usando o " nome " (slot " slot ")...")
    if (HotbarDesistiu || VaraX < 0) {                 ; nao ta vendo a hotbar: usa sem conferir
        ApertarSlot(slot)
        Sleep, 400
        ClientRect(RobloxID, cx, cy, cw, ch)
        MouseMove, % cx + cw // 2, % Round(cy + ch * 0.35), 0
        Sleep, 30
        Send, {LButton down}
        Sleep, 100
        Send, {LButton up}
        Sleep, 2500
        EquiparVara()                                  ; troca e vara: a vara volta pra mao de qualquer jeito
        Sleep, 1000
        Anotar("totem " nome " usado SEM ver a hotbar (slot " slot ") - confiro no canto se fez efeito")
        return "ok"
    }
    ApertarSlot(slot)
    x := SlotNaMaoPaciente(3)
    if (x < 0) {                                       ; nao deu pra ver nada: nao clica (podia lancar)
        Anotar("totem " nome ": apertei o " slot " e nao vi nada na mao - nao usei")
        GarantirVara()
        return "erro"
    }
    if (VaraX >= 0 && Abs(x - VaraX) <= 15 * S) {      ; a vara continuou na mao: slot vazio
        Anotar("totem " nome ": o slot " slot " ta vazio - acabou")
        return "acabou"
    }
    Sleep, 400
    ClientRect(RobloxID, cx, cy, cw, ch)
    MouseMove, % cx + cw // 2, % Round(cy + ch * 0.35), 0
    Sleep, 30
    Send, {LButton down}                               ; um clique usa o totem
    Sleep, 100
    Send, {LButton up}
    Sleep, 2500                                        ; animacao do totem
    Anotar("totem " nome " usado (slot " slot ")")
    GarantirVara()                                     ; puxa a vara de volta
    return "ok"
}

; Botao "Testar leitura do canto" (aba Totens).
PainelTestarHUD:
    if (!AcharRoblox()) {
        Status("Nao achei o Roblox! Abre o jogo e tenta de novo.")
        return
    }
    if (LerHUD())
        Status("Canto do jogo: " TextoHUD() "`n(" HudInfo ")")
    else
        Status("Nao consegui ler o canto: " HudInfo)
return


; ============================================================
;  ATUALIZACAO AUTOMATICA (PASSO 14)
; ============================================================
; Quando o macro abre, ele pergunta pro GitHub do Alex qual e a versao mais nova (o arquivo
; versao.txt). Se tiver uma mais nova, aparece o botao verde "Atualizar" no topo do painel.
; Clicando, ele mostra as novidades e PERGUNTA antes. Ai baixa o FischMacro.ahk novo, confere se
; veio inteiro, guarda o atual como FischMacro_vXX_antigo.ahk e se reabre ja atualizado.
; As configuracoes ficam no FischMacro.ini, entao continuam iguais.
;
; versao.txt (no GitHub):  1a linha = numero da versao (BuildMacro), 2a linha = nome da versao,
;                          o resto = novidades (aparecem na pergunta antes de atualizar)

; Pergunta pro GitHub (sem travar o painel: a resposta e conferida pelo ConferirAtualizacao).
ProcurarAtualizacao(avisarSeNada := false) {
    global UpdateBase, UpdReq, UpdAvisarNada, UpdComeco
    if (IsObject(UpdReq))
        return                                         ; ja ta procurando
    UpdAvisarNada := avisarSeNada
    try {
        UpdReq := ComObjCreate("WinHttp.WinHttpRequest.5.1")
        UpdReq.Open("GET", UpdateBase "versao.txt?t=" A_Now, true)   ; ?t= pra nao pegar copia velha
        UpdReq.Send()
    } catch {
        UpdReq := ""
        if (avisarSeNada)
            Status("N" Chr(0xE3) "o consegui procurar atualiza" Chr(0xE7) Chr(0xE3) "o (sem internet?).")
        return
    }
    UpdComeco := A_TickCount
    SetTimer, ConferirAtualizacao, 300
}

; De 300 em 300ms: o GitHub ja respondeu?
ConferirAtualizacao:
    if (!IsObject(UpdReq) || A_TickCount - UpdComeco > 10000) {   ; 10s sem resposta: desiste
        SetTimer, ConferirAtualizacao, Off
        UpdReq := ""
        if (UpdAvisarNada)
            Status("O GitHub n" Chr(0xE3) "o respondeu. Tenta de novo mais tarde.")
        return
    }
    updPronto := true
    try updPronto := UpdReq.WaitForResponse(0)
    if (!updPronto)
        return
    SetTimer, ConferirAtualizacao, Off
    UpdLerResposta()
return

; Le o versao.txt que chegou e, se tiver versao nova, mostra o botao "Atualizar".
UpdLerResposta() {
    global UpdReq, BuildMacro, VersaoMacro, UpdNovo, UpdVersao, UpdNovidades, UpdAvisarNada
    st := 0, txt := ""
    try {
        st := UpdReq.Status, txt := UpdReq.ResponseText
    }
    UpdReq := ""
    if (st != 200) {
        if (UpdAvisarNada)
            Status("N" Chr(0xE3) "o consegui ler a vers" Chr(0xE3) "o do GitHub (resposta " st ").")
        return
    }
    linhas := StrSplit(StrReplace(txt, "`r"), "`n")
    build := Trim(linhas[1])
    if build is not integer
    {
        if (UpdAvisarNada)
            Status("O versao.txt do GitHub t" Chr(0xE1) " estranho (a 1a linha tem que ser um n" Chr(0xFA) "mero).")
        return
    }
    novidades := ""
    Loop, % linhas.Length() - 2
        novidades .= linhas[A_Index + 2] "`n"
    if (build + 0 > BuildMacro) {
        UpdNovo := build + 0, UpdVersao := Trim(linhas[2]), UpdNovidades := Trim(novidades, "`n `t")
        if (UpdVersao = "")
            UpdVersao := build
        GuiControl, Painel:, UpdTxt, % "Atualizar pra v" UpdVersao
        GuiControl, Painel:Show, UpdBg
        GuiControl, Painel:Show, UpdTxt
        RedesenharPainel()
        Status("Tem vers" Chr(0xE3) "o nova: v" UpdVersao ". Clica no bot" Chr(0xE3) "o verde Atualizar l" Chr(0xE1) " em cima.")
    } else if (UpdAvisarNada)
        Status("Voc" Chr(0xEA) " j" Chr(0xE1) " t" Chr(0xE1) " na vers" Chr(0xE3) "o mais nova (v" VersaoMacro ").")
}

; Botao verde "Atualizar": pergunta, baixa, confere e reabre.
PainelAtualizar:
    if (Rodando) {
        Status("Para o macro (" TeclaLigar ") antes de atualizar.")
        return
    }
    MsgBox, 0x24, FischMacro, % "Atualizar o FischMacro pra v" UpdVersao "?`n`n"
        . (UpdNovidades != "" ? "Novidades:`n" UpdNovidades "`n`n" : "")
        . "Suas configura" Chr(0xE7) Chr(0xF5) "es continuam iguais (ficam no FischMacro.ini)."
    IfMsgBox, No
        return
    BaixarAtualizacao()
return

; Botao "Procurar agora" (aba Ajuda).
PainelProcurarAgora:
    Status("Procurando vers" Chr(0xE3) "o nova no GitHub...")
    ProcurarAtualizacao(true)
return

BaixarAtualizacao() {
    global UpdateBase, UpdNovo, UpdVersao, VersaoMacro
    Status("Baixando a v" UpdVersao "...")
    novo := A_ScriptDir "\FischMacro_novo.tmp"
    try {
        req := ComObjCreate("WinHttp.WinHttpRequest.5.1")
        req.Open("GET", UpdateBase "FischMacro.ahk?t=" A_Now, false)
        req.SetTimeouts(5000, 5000, 10000, 30000)
        req.Send()
        if (req.Status != 200)
            throw Exception("resposta " req.Status)
        arq := ComObjCreate("ADODB.Stream")            ; grava os bytes do jeito que vieram
        arq.Type := 1
        arq.Open()
        arq.Write(req.ResponseBody)
        arq.SaveToFile(novo, 2)
        arq.Close()
    } catch e {
        Status("N" Chr(0xE3) "o consegui baixar a atualiza" Chr(0xE7) Chr(0xE3) "o. Tenta de novo mais tarde.")
        return
    }
    ; confere: o arquivo tem que ter a linha do fim (veio inteiro) e ser mesmo da versao nova
    FileRead, conteudo, %novo%
    if (!InStr(conteudo, "; FISCHMACRO-FIM") || !InStr(conteudo, "BuildMacro := " UpdNovo " ")) {
        FileDelete, %novo%
        Status("O arquivo baixado veio incompleto ou de outra vers" Chr(0xE3) "o. N" Chr(0xE3) "o atualizei.")
        return
    }
    antigo := A_ScriptDir "\FischMacro_v" VersaoMacro "_antigo.ahk"
    FileCopy, %A_ScriptFullPath%, %antigo%, 1          ; guarda a versao atual (pra voltar se precisar)
    FileMove, %novo%, %A_ScriptFullPath%, 1
    if (ErrorLevel) {
        Status("N" Chr(0xE3) "o consegui trocar o arquivo. A vers" Chr(0xE3) "o nova ficou na pasta como FischMacro_novo.tmp.")
        return
    }
    Reload                                             ; reabre ja na versao nova
}


; ============================================================
;  PAINEL (PASSO 7)
; ============================================================
; Uma janela no estilo do DeepFish: escolhe a vara, a tecla especial e liga/desliga as
; opcoes. Tudo que muda ja fica salvo no FischMacro.ini (auto-save).

; Le as escolhas salvas (se o .ini nao existe, ficam os valores la do comeco do arquivo).
CarregarConfig() {
    global
    local v, nome
    IniRead, v, %ArquivoIni%, Geral, Vara, %Vara%
    if (InStr("|" ListaVaras "|", "|" v "|"))       ; so aceita vara que existe na lista
        Vara := v
    IniRead, v, %ArquivoIni%, Geral, Parry, % UsarParry ? 1 : 0
    UsarParry := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, Parry2, % UsarParry2 ? 1 : 0
    UsarParry2 := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, SoulJudgement, % UsarSJ ? 1 : 0
    UsarSJ := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, ConferirVara, % ConferirVara ? 1 : 0
    ConferirVara := (v = 1)
    IniRead, v, %ArquivoIni%, Hotbar, SlotVara, %SlotVara%
    SlotVara := v
    IniRead, v, %ArquivoIni%, Hotbar, SlotTroca, %SlotTroca%
    SlotTroca := v
    IniRead, v, %ArquivoIni%, Discord, URL, %A_Space%
    DiscordURL := Trim(v)
    IniRead, v, %ArquivoIni%, Discord, Avisos, % DiscordAvisos ? 1 : 0
    DiscordAvisos := (v = 1)
    IniRead, v, %ArquivoIni%, Discord, ResumoMin, %ResumoMin%
    ResumoMin := v + 0
    IniRead, v, %ArquivoIni%, Geral, TimerMin, %TimerMin%
    TimerMin := v + 0
    IniRead, v, %ArquivoIni%, Geral, ProcurarUpdate, % ProcurarUpdate ? 1 : 0
    ProcurarUpdate := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, Vigia, % UsarVigia ? 1 : 0
    UsarVigia := (v = 1)
    IniRead, v, %ArquivoIni%, Totens, Sundial, % UsarSundial ? 1 : 0
    UsarSundial := (v = 1)
    IniRead, v, %ArquivoIni%, Totens, SlotSundial, %SlotSundial%
    SlotSundial := v
    IniRead, v, %ArquivoIni%, Totens, Aurora, % UsarAurora ? 1 : 0
    UsarAurora := (v = 1)
    IniRead, v, %ArquivoIni%, Totens, SlotAurora, %SlotAurora%
    SlotAurora := v
    IniRead, v, %ArquivoIni%, Geral, Marcadores, % MostrarMarcas ? 1 : 0
    MostrarMarcas := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, GravarLog, % GravarLog ? 1 : 0
    GravarLog := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, Fotos, % GravarFlagrantes ? 1 : 0
    GravarFlagrantes := (v = 1)
    for nome in TeclaPadrao {                       ; tecla especial de cada vara
        IniRead, v, %ArquivoIni%, Teclas, % StrReplace(nome, " "), % TeclaPadrao[nome]
        TeclaDaVara[nome] := v
    }
    TeclaParry := TeclaDaVara[Vara]
}

; Salva tudo no FischMacro.ini.
SalvarConfig() {
    global
    local nome, tecla
    IniWrite, %Vara%, %ArquivoIni%, Geral, Vara
    IniWrite, % UsarParry ? 1 : 0, %ArquivoIni%, Geral, Parry
    IniWrite, % UsarParry2 ? 1 : 0, %ArquivoIni%, Geral, Parry2
    IniWrite, % UsarSJ ? 1 : 0, %ArquivoIni%, Geral, SoulJudgement
    IniWrite, % ConferirVara ? 1 : 0, %ArquivoIni%, Geral, ConferirVara
    IniWrite, %SlotVara%, %ArquivoIni%, Hotbar, SlotVara
    IniWrite, %SlotTroca%, %ArquivoIni%, Hotbar, SlotTroca
    IniWrite, %DiscordURL%, %ArquivoIni%, Discord, URL
    IniWrite, % DiscordAvisos ? 1 : 0, %ArquivoIni%, Discord, Avisos
    IniWrite, %ResumoMin%, %ArquivoIni%, Discord, ResumoMin
    IniWrite, %TimerMin%, %ArquivoIni%, Geral, TimerMin
    IniWrite, % UsarVigia ? 1 : 0, %ArquivoIni%, Geral, Vigia
    IniWrite, % ProcurarUpdate ? 1 : 0, %ArquivoIni%, Geral, ProcurarUpdate
    IniWrite, % UsarSundial ? 1 : 0, %ArquivoIni%, Totens, Sundial
    IniWrite, %SlotSundial%, %ArquivoIni%, Totens, SlotSundial
    IniWrite, % UsarAurora ? 1 : 0, %ArquivoIni%, Totens, Aurora
    IniWrite, %SlotAurora%, %ArquivoIni%, Totens, SlotAurora
    IniWrite, % MostrarMarcas ? 1 : 0, %ArquivoIni%, Geral, Marcadores
    IniWrite, % GravarLog ? 1 : 0, %ArquivoIni%, Geral, GravarLog
    IniWrite, % GravarFlagrantes ? 1 : 0, %ArquivoIni%, Geral, Fotos
    for nome, tecla in TeclaDaVara
        IniWrite, %tecla%, %ArquivoIni%, Teclas, % StrReplace(nome, " ")
}

; Monta a janela (PASSO 13: visual novo). Cabecalho com o INICIAR, menu de abas na esquerda,
; cartoes com chaves (liga/desliga) e botoezinhos de escolha. O STATUS fica sempre embaixo.
; (o desenho e gerado por tools/p130/gen.py, que tambem faz a previa em imagem)
CriarPainel() {
    global
    local i, nome
    Gui, Painel:New, -MaximizeBox +HwndPainelHwnd, FischMacro
    Gui, Painel:Color, 14161B, 0F1115            ; fundo da janela e da caixa do link do Discord
    Gui, Painel:Margin, 0, 0
    for i, nome in ["Vara", "Minigame", "Extras", "Totens", "Ajuda"]
        Abas[nome] := []
    Grupos := {}
    Grupos["Vara"] := ["Oppressor", "Black Fairy"]
    Grupos["Tecla"] := ["Clique direito", "F", "E", "Q", "R", "T", "G", "Z", "X", "C", "V", "Shift"]
    Grupos["SlotVara"] := ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    Grupos["SlotTroca"] := ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    Grupos["Resumo"] := ["Nunca", "10 min", "30 min", "1 hora"]
    Grupos["Timer"] := ["Nunca", "30 min", "1 hora", "2 horas", "3 horas", "5 horas", "8 horas"]
    Grupos["SlotSundial"] := ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    Grupos["SlotAurora"] := ["1", "2", "3", "4", "5", "6", "7", "8", "9"]
    Toggles := ["Conferir", "Parry", "Parry2", "SJ", "Marcas", "Log", "Fotos", "Avisos", "Vigia", "Sundial", "Aurora", "ProcurarUpdate"]
    Gui, Painel:Font, s20 bold cF2F4F8, Segoe UI Semibold
    Gui, Painel:Add, Text, x28 y12 w170 h40 BackgroundTrans, % "FischMacro"
    Gui, Painel:Add, Progress, x196 y24 w46 h20 Background1E3556 -E0x20000 Disabled
    Gui, Painel:Font, s9 bold c4F9DFF, Segoe UI
    Gui, Painel:Add, Text, x196 y24 w46 h20 BackgroundTrans Center +0x200, % "v" VersaoMacro ""
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x30 y50 w500 h18 BackgroundTrans, % "Macro de pesca do Fisch  •  Oppressor e Black Fairy"
    Gui, Painel:Add, Progress, x500 y24 w190 h30 Background1F7A4D -E0x20000 Disabled vUpdBg Hidden
    Gui, Painel:Font, s10 bold cFFFFFF, Segoe UI
    Gui, Painel:Add, Text, x500 y24 w190 h30 BackgroundTrans Center +0x200 vUpdTxt gPainelAtualizar Hidden, % "Atualizar"
    Gui, Painel:Add, Progress, x704 y18 w152 h42 Background2F6BD8 -E0x20000 Disabled
    Gui, Painel:Font, s11 norm cFFFFFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x704 y18 w26 h42 BackgroundTrans Center +0x200 gPainelIniciar, % "▶"
    Gui, Painel:Font, s12 bold cFFFFFF, Segoe UI
    Gui, Painel:Add, Text, x730 y18 w126 h42 BackgroundTrans +0x200 gPainelIniciar, % "INICIAR"
    Gui, Painel:Add, Progress, x0 y76 w880 h1 Background2A2E3A -E0x20000 Disabled
    Gui, Painel:Add, Progress, x190 y77 w1 h523 Background2A2E3A -E0x20000 Disabled
    Gui, Painel:Add, Progress, x14 y101 w4 h24 Background4F9DFF -E0x20000 Disabled vNavBarVara
    Gui, Painel:Font, s12 norm c4F9DFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y96 w30 h34 +0x200 vNavIcAVara gPainelNav, % "⚓"
    Gui, Painel:Font, s12 norm c5C6474, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y96 w30 h34 +0x200 vNavIcIVara gPainelNav, % "⚓"
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    Gui, Painel:Add, Text, x60 y96 w120 h34 +0x200 vNavAVara gPainelNav, % "Vara"
    Gui, Painel:Font, s11 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x60 y96 w120 h34 +0x200 vNavIVara gPainelNav, % "Vara"
    Gui, Painel:Add, Progress, x14 y145 w4 h24 Background4F9DFF -E0x20000 Disabled vNavBarMinigame
    Gui, Painel:Font, s12 norm c4F9DFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y140 w30 h34 +0x200 vNavIcAMinigame gPainelNav, % "⚔"
    Gui, Painel:Font, s12 norm c5C6474, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y140 w30 h34 +0x200 vNavIcIMinigame gPainelNav, % "⚔"
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    Gui, Painel:Add, Text, x60 y140 w120 h34 +0x200 vNavAMinigame gPainelNav, % "Minigame"
    Gui, Painel:Font, s11 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x60 y140 w120 h34 +0x200 vNavIMinigame gPainelNav, % "Minigame"
    Gui, Painel:Add, Progress, x14 y189 w4 h24 Background4F9DFF -E0x20000 Disabled vNavBarExtras
    Gui, Painel:Font, s12 norm c4F9DFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y184 w30 h34 +0x200 vNavIcAExtras gPainelNav, % "⚡"
    Gui, Painel:Font, s12 norm c5C6474, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y184 w30 h34 +0x200 vNavIcIExtras gPainelNav, % "⚡"
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    Gui, Painel:Add, Text, x60 y184 w120 h34 +0x200 vNavAExtras gPainelNav, % "Extras"
    Gui, Painel:Font, s11 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x60 y184 w120 h34 +0x200 vNavIExtras gPainelNav, % "Extras"
    Gui, Painel:Add, Progress, x14 y233 w4 h24 Background4F9DFF -E0x20000 Disabled vNavBarTotens
    Gui, Painel:Font, s12 norm c4F9DFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y228 w30 h34 +0x200 vNavIcATotens gPainelNav, % "☾"
    Gui, Painel:Font, s12 norm c5C6474, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y228 w30 h34 +0x200 vNavIcITotens gPainelNav, % "☾"
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    Gui, Painel:Add, Text, x60 y228 w120 h34 +0x200 vNavATotens gPainelNav, % "Totens"
    Gui, Painel:Font, s11 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x60 y228 w120 h34 +0x200 vNavITotens gPainelNav, % "Totens"
    Gui, Painel:Add, Progress, x14 y277 w4 h24 Background4F9DFF -E0x20000 Disabled vNavBarAjuda
    Gui, Painel:Font, s12 norm c4F9DFF, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y272 w30 h34 +0x200 vNavIcAAjuda gPainelNav, % "ℹ"
    Gui, Painel:Font, s12 norm c5C6474, Segoe UI Symbol
    Gui, Painel:Add, Text, x28 y272 w30 h34 +0x200 vNavIcIAjuda gPainelNav, % "ℹ"
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    Gui, Painel:Add, Text, x60 y272 w120 h34 +0x200 vNavAAjuda gPainelNav, % "Ajuda"
    Gui, Painel:Font, s11 norm c8B93A3, Segoe UI
    Gui, Painel:Add, Text, x60 y272 w120 h34 +0x200 vNavIAjuda gPainelNav, % "Ajuda"
    Gui, Painel:Font, s8 norm c5C6474, Segoe UI
    Gui, Painel:Add, Text, x28 y536 w150 h44, % "" TeclaLigar " começa/para no jogo`n" TeclaPainel " volta pra cá"
    Gui, Painel:Font, s16 bold cF2F4F8, Segoe UI Semibold
    PainelAdd("Vara", "Text", "x214 y88 w640 h32", "Vara e hotbar")
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    PainelAdd("Vara", "Text", "x216 y122 w640 h18", "Qual vara o macro joga e onde ela fica na sua hotbar.")
    PainelAdd("Vara", "Progress", "x214 y150 w642 h146 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Vara", "Text", "x232 y162 w606 h16 BackgroundTrans", "VARA  (use a skin padrão)")
    PainelAdd("Vara", "Progress", "x232 y176 w200 h40 Background272B36 -E0x20000 Disabled vChipP_Vara_1")
    Gui, Painel:Font, s11 bold cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x232 y176 w200 h40 BackgroundTrans Center +0x200 vChipT_Vara_1 gPainelChip", "Oppressor")
    PainelAdd("Vara", "Progress", "x442 y176 w200 h40 Background272B36 -E0x20000 Disabled vChipP_Vara_2")
    PainelAdd("Vara", "Text", "x442 y176 w200 h40 BackgroundTrans Center +0x200 vChipT_Vara_2 gPainelChip", "Black Fairy")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Vara", "Text", "x232 y228 w400 h16 BackgroundTrans", "TECLA ESPECIAL  (a mesma que você usa no Fisch)")
    PainelAdd("Vara", "Progress", "x232 y250 w92 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_1")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x232 y250 w92 h28 BackgroundTrans Center +0x200 vChipT_Tecla_1 gPainelChip", "Clique dir.")
    PainelAdd("Vara", "Progress", "x330 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_2")
    PainelAdd("Vara", "Text", "x330 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_2 gPainelChip", "F")
    PainelAdd("Vara", "Progress", "x366 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_3")
    PainelAdd("Vara", "Text", "x366 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_3 gPainelChip", "E")
    PainelAdd("Vara", "Progress", "x402 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_4")
    PainelAdd("Vara", "Text", "x402 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_4 gPainelChip", "Q")
    PainelAdd("Vara", "Progress", "x438 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_5")
    PainelAdd("Vara", "Text", "x438 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_5 gPainelChip", "R")
    PainelAdd("Vara", "Progress", "x474 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_6")
    PainelAdd("Vara", "Text", "x474 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_6 gPainelChip", "T")
    PainelAdd("Vara", "Progress", "x510 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_7")
    PainelAdd("Vara", "Text", "x510 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_7 gPainelChip", "G")
    PainelAdd("Vara", "Progress", "x546 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_8")
    PainelAdd("Vara", "Text", "x546 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_8 gPainelChip", "Z")
    PainelAdd("Vara", "Progress", "x582 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_9")
    PainelAdd("Vara", "Text", "x582 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_9 gPainelChip", "X")
    PainelAdd("Vara", "Progress", "x618 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_10")
    PainelAdd("Vara", "Text", "x618 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_10 gPainelChip", "C")
    PainelAdd("Vara", "Progress", "x654 y250 w30 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_11")
    PainelAdd("Vara", "Text", "x654 y250 w30 h28 BackgroundTrans Center +0x200 vChipT_Tecla_11 gPainelChip", "V")
    PainelAdd("Vara", "Progress", "x690 y250 w50 h28 Background272B36 -E0x20000 Disabled vChipP_Tecla_12")
    PainelAdd("Vara", "Text", "x690 y250 w50 h28 BackgroundTrans Center +0x200 vChipT_Tecla_12 gPainelChip", "Shift")
    PainelAdd("Vara", "Progress", "x214 y306 w642 h112 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Vara", "Text", "x232 y318 w606 h16 BackgroundTrans", "HOTBAR")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x232 y332 w120 h28 BackgroundTrans +0x200", "Slot da vara")
    PainelAdd("Vara", "Progress", "x360 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_1")
    Gui, Painel:Font, s10 bold cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x360 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_1 gPainelChip", "1")
    PainelAdd("Vara", "Progress", "x393 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_2")
    PainelAdd("Vara", "Text", "x393 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_2 gPainelChip", "2")
    PainelAdd("Vara", "Progress", "x426 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_3")
    PainelAdd("Vara", "Text", "x426 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_3 gPainelChip", "3")
    PainelAdd("Vara", "Progress", "x459 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_4")
    PainelAdd("Vara", "Text", "x459 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_4 gPainelChip", "4")
    PainelAdd("Vara", "Progress", "x492 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_5")
    PainelAdd("Vara", "Text", "x492 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_5 gPainelChip", "5")
    PainelAdd("Vara", "Progress", "x525 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_6")
    PainelAdd("Vara", "Text", "x525 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_6 gPainelChip", "6")
    PainelAdd("Vara", "Progress", "x558 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_7")
    PainelAdd("Vara", "Text", "x558 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_7 gPainelChip", "7")
    PainelAdd("Vara", "Progress", "x591 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_8")
    PainelAdd("Vara", "Text", "x591 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_8 gPainelChip", "8")
    PainelAdd("Vara", "Progress", "x624 y332 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotVara_9")
    PainelAdd("Vara", "Text", "x624 y332 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotVara_9 gPainelChip", "9")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x232 y370 w120 h28 BackgroundTrans +0x200", "Slot de troca")
    PainelAdd("Vara", "Progress", "x360 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_1")
    Gui, Painel:Font, s10 bold cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x360 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_1 gPainelChip", "1")
    PainelAdd("Vara", "Progress", "x393 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_2")
    PainelAdd("Vara", "Text", "x393 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_2 gPainelChip", "2")
    PainelAdd("Vara", "Progress", "x426 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_3")
    PainelAdd("Vara", "Text", "x426 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_3 gPainelChip", "3")
    PainelAdd("Vara", "Progress", "x459 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_4")
    PainelAdd("Vara", "Text", "x459 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_4 gPainelChip", "4")
    PainelAdd("Vara", "Progress", "x492 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_5")
    PainelAdd("Vara", "Text", "x492 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_5 gPainelChip", "5")
    PainelAdd("Vara", "Progress", "x525 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_6")
    PainelAdd("Vara", "Text", "x525 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_6 gPainelChip", "6")
    PainelAdd("Vara", "Progress", "x558 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_7")
    PainelAdd("Vara", "Text", "x558 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_7 gPainelChip", "7")
    PainelAdd("Vara", "Progress", "x591 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_8")
    PainelAdd("Vara", "Text", "x591 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_8 gPainelChip", "8")
    PainelAdd("Vara", "Progress", "x624 y370 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotTroca_9")
    PainelAdd("Vara", "Text", "x624 y370 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotTroca_9 gPainelChip", "9")
    PainelAdd("Vara", "Progress", "x214 y432 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Conferir")
    PainelAdd("Vara", "Progress", "x232 y432 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Conferir")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Vara", "Text", "x214 y432 w36 h18 BackgroundTrans vTglC_Conferir gPainelToggle", "")
    PainelAdd("Vara", "Text", "x262 y430 w600 h22 BackgroundTrans +0x200 vTglL_Conferir gPainelToggle", "Conferir se a vara tá na mão antes de cada lançamento (olha a hotbar)")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Vara", "Text", "x214 y458 w642 h18 vCtlAviso", "")
    Gui, Painel:Font, s16 bold cF2F4F8, Segoe UI Semibold
    PainelAdd("Minigame", "Text", "x214 y88 w640 h32", "Minigame")
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    PainelAdd("Minigame", "Text", "x216 y122 w640 h18", "O que o macro faz enquanto o peixe tá no minigame.")
    PainelAdd("Minigame", "Progress", "x214 y150 w314 h112 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Minigame", "Text", "x232 y162 w278 h16 BackgroundTrans", "OPPRESSOR")
    PainelAdd("Minigame", "Progress", "x232 y184 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Parry")
    PainelAdd("Minigame", "Progress", "x250 y184 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Parry")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Minigame", "Text", "x232 y184 w36 h18 BackgroundTrans vTglC_Parry gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x280 y182 w250 h22 BackgroundTrans +0x200 vTglL_Parry gPainelToggle", "Parry (caixa acesa)")
    PainelAdd("Minigame", "Progress", "x232 y220 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Parry2")
    PainelAdd("Minigame", "Progress", "x250 y220 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Parry2")
    PainelAdd("Minigame", "Text", "x232 y220 w36 h18 BackgroundTrans vTglC_Parry2 gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x280 y218 w250 h22 BackgroundTrans +0x200 vTglL_Parry2 gPainelToggle", "2º parry (bola que volta)")
    PainelAdd("Minigame", "Progress", "x542 y150 w314 h112 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Minigame", "Text", "x560 y162 w278 h16 BackgroundTrans", "BLACK FAIRY")
    PainelAdd("Minigame", "Progress", "x560 y184 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_SJ")
    PainelAdd("Minigame", "Progress", "x578 y184 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_SJ")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Minigame", "Text", "x560 y184 w36 h18 BackgroundTrans vTglC_SJ gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x608 y182 w250 h22 BackgroundTrans +0x200 vTglL_SJ gPainelToggle", "Soul Judgement")
    PainelAdd("Minigame", "Progress", "x214 y276 w642 h150 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Minigame", "Text", "x232 y288 w606 h16 BackgroundTrans", "FERRAMENTAS  (pra conferir e pro Claude analisar)")
    PainelAdd("Minigame", "Progress", "x232 y310 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Marcas")
    PainelAdd("Minigame", "Progress", "x250 y310 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Marcas")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Minigame", "Text", "x232 y310 w36 h18 BackgroundTrans vTglC_Marcas gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x280 y308 w520 h22 BackgroundTrans +0x200 vTglL_Marcas gPainelToggle", "Marcadores coloridos na tela  (F4 liga/desliga)")
    PainelAdd("Minigame", "Progress", "x232 y346 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Log")
    PainelAdd("Minigame", "Progress", "x250 y346 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Log")
    PainelAdd("Minigame", "Text", "x232 y346 w36 h18 BackgroundTrans vTglC_Log gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x280 y344 w520 h22 BackgroundTrans +0x200 vTglL_Log gPainelToggle", "Gravar log e diário  (FischMacro_log5.csv e FischMacro_diario.txt)")
    PainelAdd("Minigame", "Progress", "x232 y382 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Fotos")
    PainelAdd("Minigame", "Progress", "x250 y382 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Fotos")
    PainelAdd("Minigame", "Text", "x232 y382 w36 h18 BackgroundTrans vTglC_Fotos gPainelToggle", "")
    PainelAdd("Minigame", "Text", "x280 y380 w520 h22 BackgroundTrans +0x200 vTglL_Fotos gPainelToggle", "Fotos do 2º parry / Soul Judgement  (ocupam espaço: deixe desligado)")
    Gui, Painel:Font, s16 bold cF2F4F8, Segoe UI Semibold
    PainelAdd("Extras", "Text", "x214 y88 w640 h32", "Extras")
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    PainelAdd("Extras", "Text", "x216 y122 w640 h18", "Avisos no Discord, timer e o vigia anti-trava.")
    PainelAdd("Extras", "Progress", "x214 y150 w642 h158 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Extras", "Text", "x232 y162 w606 h16 BackgroundTrans", "DISCORD")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Extras", "Edit", "x232 y176 w500 h26 vCtlDiscordURL Password gPainelOpcao")
    PainelAdd("Extras", "Progress", "x744 y175 w94 h28 Background2F6BD8 -E0x20000 Disabled")
    Gui, Painel:Font, s10 bold cFFFFFF, Segoe UI
    PainelAdd("Extras", "Text", "x744 y175 w94 h28 BackgroundTrans Center +0x200 gPainelTestarDiscord", "Testar")
    Gui, Painel:Font, s8 norm c5C6474, Segoe UI
    PainelAdd("Extras", "Text", "x232 y206 w600 h16 BackgroundTrans", "Link do webhook: no Discord, editar canal › Integrações › Webhooks › Novo webhook › Copiar URL")
    PainelAdd("Extras", "Progress", "x232 y232 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Avisos")
    PainelAdd("Extras", "Progress", "x250 y232 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Avisos")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Extras", "Text", "x232 y232 w36 h18 BackgroundTrans vTglC_Avisos gPainelToggle", "")
    PainelAdd("Extras", "Text", "x280 y230 w520 h22 BackgroundTrans +0x200 vTglL_Avisos gPainelToggle", "Avisar quando ligar/parar, travar ou o Roblox fechar")
    PainelAdd("Extras", "Text", "x232 y266 w130 h28 BackgroundTrans +0x200", "Resumo a cada")
    PainelAdd("Extras", "Progress", "x368 y266 w64 h28 Background272B36 -E0x20000 Disabled vChipP_Resumo_1")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Extras", "Text", "x368 y266 w64 h28 BackgroundTrans Center +0x200 vChipT_Resumo_1 gPainelChip", "Nunca")
    PainelAdd("Extras", "Progress", "x438 y266 w64 h28 Background272B36 -E0x20000 Disabled vChipP_Resumo_2")
    PainelAdd("Extras", "Text", "x438 y266 w64 h28 BackgroundTrans Center +0x200 vChipT_Resumo_2 gPainelChip", "10 min")
    PainelAdd("Extras", "Progress", "x508 y266 w64 h28 Background272B36 -E0x20000 Disabled vChipP_Resumo_3")
    PainelAdd("Extras", "Text", "x508 y266 w64 h28 BackgroundTrans Center +0x200 vChipT_Resumo_3 gPainelChip", "30 min")
    PainelAdd("Extras", "Progress", "x578 y266 w64 h28 Background272B36 -E0x20000 Disabled vChipP_Resumo_4")
    PainelAdd("Extras", "Text", "x578 y266 w64 h28 BackgroundTrans Center +0x200 vChipT_Resumo_4 gPainelChip", "1 hora")
    PainelAdd("Extras", "Progress", "x214 y320 w642 h132 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Extras", "Text", "x232 y332 w606 h16 BackgroundTrans", "SEGURANÇA")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Extras", "Text", "x232 y346 w180 h28 BackgroundTrans +0x200", "Parar sozinho depois de")
    PainelAdd("Extras", "Progress", "x420 y346 w60 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_1")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Extras", "Text", "x420 y346 w60 h28 BackgroundTrans Center +0x200 vChipT_Timer_1 gPainelChip", "Nunca")
    PainelAdd("Extras", "Progress", "x486 y346 w60 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_2")
    PainelAdd("Extras", "Text", "x486 y346 w60 h28 BackgroundTrans Center +0x200 vChipT_Timer_2 gPainelChip", "30 min")
    PainelAdd("Extras", "Progress", "x552 y346 w40 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_3")
    PainelAdd("Extras", "Text", "x552 y346 w40 h28 BackgroundTrans Center +0x200 vChipT_Timer_3 gPainelChip", "1 h")
    PainelAdd("Extras", "Progress", "x598 y346 w40 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_4")
    PainelAdd("Extras", "Text", "x598 y346 w40 h28 BackgroundTrans Center +0x200 vChipT_Timer_4 gPainelChip", "2 h")
    PainelAdd("Extras", "Progress", "x644 y346 w40 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_5")
    PainelAdd("Extras", "Text", "x644 y346 w40 h28 BackgroundTrans Center +0x200 vChipT_Timer_5 gPainelChip", "3 h")
    PainelAdd("Extras", "Progress", "x690 y346 w40 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_6")
    PainelAdd("Extras", "Text", "x690 y346 w40 h28 BackgroundTrans Center +0x200 vChipT_Timer_6 gPainelChip", "5 h")
    PainelAdd("Extras", "Progress", "x736 y346 w40 h28 Background272B36 -E0x20000 Disabled vChipP_Timer_7")
    PainelAdd("Extras", "Text", "x736 y346 w40 h28 BackgroundTrans Center +0x200 vChipT_Timer_7 gPainelChip", "8 h")
    PainelAdd("Extras", "Progress", "x232 y386 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Vigia")
    PainelAdd("Extras", "Progress", "x250 y386 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Vigia")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Extras", "Text", "x232 y386 w36 h18 BackgroundTrans vTglC_Vigia gPainelToggle", "")
    PainelAdd("Extras", "Text", "x280 y384 w520 h22 BackgroundTrans +0x200 vTglL_Vigia gPainelToggle", "Vigia anti-trava")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Extras", "Text", "x280 y410 w560 h34 BackgroundTrans", "A cada 3 lançamentos sem peixe guarda e puxa a vara; com 6 avisa no Discord; com 20 (~10 min) para o macro.")
    Gui, Painel:Font, s16 bold cF2F4F8, Segoe UI Semibold
    PainelAdd("Totens", "Text", "x214 y88 w640 h32", "Totens")
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    PainelAdd("Totens", "Text", "x216 y122 w640 h18", "Sempre de noite com o Sundial e uma Aurora a cada noite.")
    PainelAdd("Totens", "Progress", "x214 y150 w642 h104 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Totens", "Text", "x232 y162 w606 h16 BackgroundTrans", "SUNDIAL")
    PainelAdd("Totens", "Progress", "x232 y180 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Sundial")
    PainelAdd("Totens", "Progress", "x250 y180 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Sundial")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Totens", "Text", "x232 y180 w36 h18 BackgroundTrans vTglC_Sundial gPainelToggle", "")
    PainelAdd("Totens", "Text", "x280 y178 w520 h22 BackgroundTrans +0x200 vTglL_Sundial gPainelToggle", "Se for dia, usa o Sundial (vira noite)")
    PainelAdd("Totens", "Text", "x232 y214 w60 h28 BackgroundTrans +0x200", "Slot")
    PainelAdd("Totens", "Progress", "x290 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_1")
    Gui, Painel:Font, s10 bold cF2F4F8, Segoe UI
    PainelAdd("Totens", "Text", "x290 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_1 gPainelChip", "1")
    PainelAdd("Totens", "Progress", "x323 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_2")
    PainelAdd("Totens", "Text", "x323 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_2 gPainelChip", "2")
    PainelAdd("Totens", "Progress", "x356 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_3")
    PainelAdd("Totens", "Text", "x356 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_3 gPainelChip", "3")
    PainelAdd("Totens", "Progress", "x389 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_4")
    PainelAdd("Totens", "Text", "x389 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_4 gPainelChip", "4")
    PainelAdd("Totens", "Progress", "x422 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_5")
    PainelAdd("Totens", "Text", "x422 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_5 gPainelChip", "5")
    PainelAdd("Totens", "Progress", "x455 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_6")
    PainelAdd("Totens", "Text", "x455 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_6 gPainelChip", "6")
    PainelAdd("Totens", "Progress", "x488 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_7")
    PainelAdd("Totens", "Text", "x488 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_7 gPainelChip", "7")
    PainelAdd("Totens", "Progress", "x521 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_8")
    PainelAdd("Totens", "Text", "x521 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_8 gPainelChip", "8")
    PainelAdd("Totens", "Progress", "x554 y214 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotSundial_9")
    PainelAdd("Totens", "Text", "x554 y214 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotSundial_9 gPainelChip", "9")
    PainelAdd("Totens", "Progress", "x214 y264 w642 h104 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Totens", "Text", "x232 y276 w606 h16 BackgroundTrans", "AURORA")
    PainelAdd("Totens", "Progress", "x232 y294 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_Aurora")
    PainelAdd("Totens", "Progress", "x250 y294 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_Aurora")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Totens", "Text", "x232 y294 w36 h18 BackgroundTrans vTglC_Aurora gPainelToggle", "")
    PainelAdd("Totens", "Text", "x280 y292 w520 h22 BackgroundTrans +0x200 vTglL_Aurora gPainelToggle", "De noite, sem aurora no céu, usa uma Aurora")
    PainelAdd("Totens", "Text", "x232 y328 w60 h28 BackgroundTrans +0x200", "Slot")
    PainelAdd("Totens", "Progress", "x290 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_1")
    Gui, Painel:Font, s10 bold cF2F4F8, Segoe UI
    PainelAdd("Totens", "Text", "x290 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_1 gPainelChip", "1")
    PainelAdd("Totens", "Progress", "x323 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_2")
    PainelAdd("Totens", "Text", "x323 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_2 gPainelChip", "2")
    PainelAdd("Totens", "Progress", "x356 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_3")
    PainelAdd("Totens", "Text", "x356 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_3 gPainelChip", "3")
    PainelAdd("Totens", "Progress", "x389 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_4")
    PainelAdd("Totens", "Text", "x389 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_4 gPainelChip", "4")
    PainelAdd("Totens", "Progress", "x422 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_5")
    PainelAdd("Totens", "Text", "x422 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_5 gPainelChip", "5")
    PainelAdd("Totens", "Progress", "x455 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_6")
    PainelAdd("Totens", "Text", "x455 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_6 gPainelChip", "6")
    PainelAdd("Totens", "Progress", "x488 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_7")
    PainelAdd("Totens", "Text", "x488 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_7 gPainelChip", "7")
    PainelAdd("Totens", "Progress", "x521 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_8")
    PainelAdd("Totens", "Text", "x521 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_8 gPainelChip", "8")
    PainelAdd("Totens", "Progress", "x554 y328 w28 h28 Background272B36 -E0x20000 Disabled vChipP_SlotAurora_9")
    PainelAdd("Totens", "Text", "x554 y328 w28 h28 BackgroundTrans Center +0x200 vChipT_SlotAurora_9 gPainelChip", "9")
    PainelAdd("Totens", "Progress", "x214 y382 w230 h32 Background2F6BD8 -E0x20000 Disabled")
    Gui, Painel:Font, s10 bold cFFFFFF, Segoe UI
    PainelAdd("Totens", "Text", "x214 y382 w230 h32 BackgroundTrans Center +0x200 gPainelTestarHUD", "Testar leitura do canto")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Totens", "Text", "x458 y380 w398 h50", "Lê o sol/lua e a aurora no canto de baixo à direita. Só usa totem se ler 2x a mesma coisa. Slot vazio = acabou (avisa no Discord).")
    Gui, Painel:Font, s8 norm c5C6474, Segoe UI
    PainelAdd("Totens", "Text", "x214 y438 w642 h18", "Rainbow, Shiny e Mutation: no próximo passo (preciso ver o ícone de cada um ativo).")
    Gui, Painel:Font, s16 bold cF2F4F8, Segoe UI Semibold
    PainelAdd("Ajuda", "Text", "x214 y88 w640 h32", "Ajuda")
    Gui, Painel:Font, s9 norm c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x216 y122 w640 h18", "Teclas e dicas.")
    PainelAdd("Ajuda", "Progress", "x214 y150 w642 h172 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y162 w606 h16 BackgroundTrans", "TECLAS  (funcionam com o jogo na frente)")
    PainelAdd("Ajuda", "Progress", "x232 y178 w44 h22 Background272B36 -E0x20000 Disabled")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y178 w44 h22 BackgroundTrans Center +0x200", "" TeclaLigar "")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x288 y178 w540 h22 BackgroundTrans +0x200", "começa / para  (o painelzinho do canto continua)")
    PainelAdd("Ajuda", "Progress", "x232 y205 w44 h22 Background272B36 -E0x20000 Disabled")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y205 w44 h22 BackgroundTrans Center +0x200", "" TeclaRecarregar "")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x288 y205 w540 h22 BackgroundTrans +0x200", "recarrega o macro  (zera as estatísticas)")
    PainelAdd("Ajuda", "Progress", "x232 y232 w44 h22 Background272B36 -E0x20000 Disabled")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y232 w44 h22 BackgroundTrans Center +0x200", "" TeclaFechar "")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x288 y232 w540 h22 BackgroundTrans +0x200", "fecha o macro")
    PainelAdd("Ajuda", "Progress", "x232 y259 w44 h22 Background272B36 -E0x20000 Disabled")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y259 w44 h22 BackgroundTrans Center +0x200", "" TeclaMarcas "")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x288 y259 w540 h22 BackgroundTrans +0x200", "mostra / esconde os marcadores")
    PainelAdd("Ajuda", "Progress", "x232 y286 w44 h22 Background272B36 -E0x20000 Disabled")
    Gui, Painel:Font, s9 bold cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y286 w44 h22 BackgroundTrans Center +0x200", "" TeclaPainel "")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x288 y286 w540 h22 BackgroundTrans +0x200", "para e volta pra este painel")
    PainelAdd("Ajuda", "Progress", "x214 y332 w642 h78 Background1C1F27 -E0x20000 Disabled")
    Gui, Painel:Font, s8 bold c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y344 w606 h16 BackgroundTrans", "ATUALIZAÇÕES  (do GitHub do Alex)")
    PainelAdd("Ajuda", "Progress", "x232 y364 w18 h18 Background6B7385 -E0x20000 Disabled vTglA_ProcurarUpdate")
    PainelAdd("Ajuda", "Progress", "x250 y364 w18 h18 Background2A2E3A -E0x20000 Disabled vTglB_ProcurarUpdate")
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y364 w36 h18 BackgroundTrans vTglC_ProcurarUpdate gPainelToggle", "")
    PainelAdd("Ajuda", "Text", "x280 y362 w380 h22 BackgroundTrans +0x200 vTglL_ProcurarUpdate gPainelToggle", "Procurar versão nova quando o macro abrir")
    PainelAdd("Ajuda", "Progress", "x700 y360 w138 h28 Background2F6BD8 -E0x20000 Disabled")
    Gui, Painel:Font, s10 bold cFFFFFF, Segoe UI
    PainelAdd("Ajuda", "Text", "x700 y360 w138 h28 BackgroundTrans Center +0x200 gPainelProcurarAgora", "Procurar agora")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x232 y386 w300 h18 BackgroundTrans", "Versão instalada: v" VersaoMacro "")
    Gui, Painel:Font, s9 bold c4F9DFF, Segoe UI
    PainelAdd("Ajuda", "Text", "x214 y418 w16 h18", "•")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x230 y418 w626 h18", "Tudo que você muda aqui fica salvo no FischMacro.ini (o link do Discord também: não compartilhe esse arquivo).")
    Gui, Painel:Font, s9 bold c4F9DFF, Segoe UI
    PainelAdd("Ajuda", "Text", "x214 y437 w16 h18", "•")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x230 y437 w626 h18", "Se nem um autoclicker conseguir clicar no Roblox, reinicia o PC. Deixa o Roblox em tela cheia (F11).")
    Gui, Painel:Font, s9 bold c4F9DFF, Segoe UI
    PainelAdd("Ajuda", "Text", "x214 y456 w16 h18", "•")
    Gui, Painel:Font, s8 norm c8B93A3, Segoe UI
    PainelAdd("Ajuda", "Text", "x230 y456 w626 h18", "Fechar esta janela fecha o macro.")
    Gui, Painel:Add, Progress, x214 y488 w3 h96 Background4F9DFF -E0x20000 Disabled
    Gui, Painel:Font, s8 bold c4F9DFF, Segoe UI
    Gui, Painel:Add, Text, x226 y486 w200 h16, % "STATUS"
    Gui, Painel:Font, s9 norm cC9CED8, Consolas
    Gui, Painel:Add, Text, x226 y504 w628 h84 vCtlStatus, % "Pronto!"
    Gui, Painel:Font, s10 norm cF2F4F8, Segoe UI
    ; --- valores salvos -> chaves e botoezinhos ---
    CtlConferir := ConferirVara ? 1 : 0, CtlParry := UsarParry ? 1 : 0, CtlParry2 := UsarParry2 ? 1 : 0
    CtlSJ := UsarSJ ? 1 : 0, CtlMarcas := MostrarMarcas ? 1 : 0, CtlLog := GravarLog ? 1 : 0
    CtlFotos := GravarFlagrantes ? 1 : 0, CtlAvisos := DiscordAvisos ? 1 : 0, CtlVigia := UsarVigia ? 1 : 0
    CtlSundial := UsarSundial ? 1 : 0, CtlAurora := UsarAurora ? 1 : 0, CtlProcurarUpdate := ProcurarUpdate ? 1 : 0
    CtlVara := Vara, CtlTecla := NomeDaTecla(TeclaParry), CtlSlotVara := SlotVara, CtlSlotTroca := SlotTroca
    CtlResumo := TextoDosMinutos(ResumoMin), CtlTimer := TextoDosMinutos(TimerMin)
    CtlSlotSundial := SlotSundial, CtlSlotAurora := SlotAurora
    GuiControl, Painel:, CtlDiscordURL, %DiscordURL%
    for i, nome in Toggles
        PintarToggle(nome, false)
    for nome in Grupos
        PintarChips(nome, false)
    AtualizarAviso()
    MostrarAba(AbaAtual)
    Gui, Painel:Show, w880 h600
}

; Poe um controle numa aba (e anota, pra esconder/mostrar junto com a aba).
PainelAdd(aba, tipo, opcoes, texto := "") {
    global
    local h
    Gui, Painel:Add, %tipo%, %opcoes% Hwndh, %texto%
    Abas[aba].Push(h)
    return h
}

; Pinta uma chave: ligada = trilho azul escuro + "bolinha" azul na direita;
; desligada = "bolinha" cinza na esquerda + trilho escuro.
PintarToggle(nome, redesenhar := true) {
    global
    local ligado
    ligado := Ctl%nome%
    GuiControl, % "Painel:+Background" (ligado ? "1E3556" : "6B7385"), TglA_%nome%
    GuiControl, % "Painel:+Background" (ligado ? "4F9DFF" : "2A2E3A"), TglB_%nome%
    if (redesenhar)
        RedesenharPainel()
}

; Pinta um grupo de botoezinhos: o escolhido fica azul.
PintarChips(grupo, redesenhar := true) {
    global
    local i, v, sel
    sel := Ctl%grupo%
    for i, v in Grupos[grupo] {
        GuiControl, % "Painel:+Background" ((v = sel) ? "4F9DFF" : "272B36"), ChipP_%grupo%_%i%
        GuiControl, % "Painel:+c" ((v = sel) ? "FFFFFF" : "AEB4C2"), ChipT_%grupo%_%i%
    }
    if (redesenhar)
        RedesenharPainel()
}

; Redesenha a janela inteira (assim os textos sempre ficam por cima dos cartoes).
RedesenharPainel() {
    global PainelHwnd
    WinSet, Redraw, , ahk_id %PainelHwnd%
}

; Mostra so os controles da aba escolhida e marca ela no menu.
MostrarAba(nome) {
    global Abas, AbaAtual
    for aba, lista in Abas {
        acao := (aba = nome) ? "Show" : "Hide"
        for i, h in lista
            GuiControl, Painel:%acao%, %h%
        GuiControl, Painel:%acao%, NavBar%aba%           ; risquinho azul
        GuiControl, Painel:%acao%, NavA%aba%             ; nome branco
        GuiControl, Painel:%acao%, NavIcA%aba%           ; icone azul
        acao := (aba = nome) ? "Hide" : "Show"
        GuiControl, Painel:%acao%, NavI%aba%             ; nome cinza
        GuiControl, Painel:%acao%, NavIcI%aba%           ; icone cinza
    }
    AbaAtual := nome
    RedesenharPainel()
}

; Clicou numa aba do menu (no icone ou no nome).
PainelNav:
    MostrarAba(RegExReplace(A_GuiControl, "^Nav(IcA|IcI|A|I)"))   ; "NavIcIExtras" -> "Extras"
return

; Clicou numa chave (ou no texto dela): liga/desliga e ja vale.
PainelToggle:
    nomeTgl := SubStr(A_GuiControl, 6)                 ; "TglL_Parry" -> "Parry"
    Ctl%nomeTgl% := !Ctl%nomeTgl%
    PintarToggle(nomeTgl)
    Gosub, PainelOpcao
return

; Clicou num botaozinho de escolha (vara, tecla, slot, resumo, timer).
PainelChip:
    partesChip := StrSplit(A_GuiControl, "_")          ; "ChipT_SlotVara_3" -> SlotVara, 3
    grupoChip := partesChip[2]
    Ctl%grupoChip% := Grupos[grupoChip][partesChip[3] + 0]
    PintarChips(grupoChip)
    if (grupoChip = "Vara")
        Gosub, PainelVara
    else if (grupoChip = "Tecla")
        Gosub, PainelTecla
    else
        Gosub, PainelOpcao
return

; ============================================================
;  PAINELZINHO DO CANTO (PASSO 13)
; ============================================================
; Uma caixinha escura de cantos redondos no canto da tela (bem acima da faixa que o macro
; fotografa). Nao pega clique (o clique passa pro jogo) e nao rouba o foco do Roblox.
MiniCriar() {
    global
    Gui, Mini:New, +AlwaysOnTop -Caption +ToolWindow +E0x20 -DPIScale +HwndMiniHwnd
    Gui, Mini:Color, 111318
    Gui, Mini:Margin, 0, 0
    Gui, Mini:Add, Progress, x0 y0 w5 h172 Background6B7385 -E0x20000 Disabled vMiniFaixa
    Gui, Mini:Font, s10 bold c6B7385, Segoe UI
    Gui, Mini:Add, Text, x18 y9 w150 h20 vMiniEstado, PARADO
    Gui, Mini:Font, s9 norm c8B93A3, Segoe UI
    Gui, Mini:Add, Text, x170 y10 w254 h20 Right vMiniVara
    Gui, Mini:Font, s10 norm cF2F4F8, Segoe UI
    Gui, Mini:Add, Text, x18 y33 w406 h22 vMiniSessao
    Gui, Mini:Add, Progress, x18 y60 w406 h1 Background2A2E3A -E0x20000 Disabled
    Gui, Mini:Font, s9 norm cD7DCE5, Segoe UI
    Gui, Mini:Add, Text, x18 y67 w406 h34 vMiniEtapa
    Gui, Mini:Font, s8 norm c8B93A3, Consolas
    Gui, Mini:Add, Text, x18 y102 w406 h44 vMiniDetalhe
    Gui, Mini:Font, s8 norm c5C6474, Segoe UI
    Gui, Mini:Add, Text, x18 y150 w406 h16 vMiniTeclas
    MiniVisivel := false
}

; Atualiza o painelzinho (so mexe no que mudou, pra nao piscar) e mostra ele se tiver escondido.
MiniAtualizar(texto) {
    global Rodando, Pausado, Vara, TeclaLigar, TeclaRecarregar, TeclaFechar, TeclaMarcas, TeclaPainel
    global MiniHwnd, MiniVisivel, TelaAviso
    static ultEstado := "", ultCorFim := ""
    estado := !Rodando ? "PARADO" : (Pausado ? "PAUSADO" : "RODANDO")
    if (estado != ultEstado) {
        ultEstado := estado
        cor := (estado = "RODANDO") ? "3DDC84" : ((estado = "PAUSADO") ? "F5C451" : "6B7385")
        GuiControl, Mini:, MiniEstado, %estado%
        GuiControl, Mini:+c%cor%, MiniEstado
        GuiControl, Mini:+Background%cor%, MiniFaixa
        GuiControl, Mini:MoveDraw, MiniEstado
        GuiControl, Mini:MoveDraw, MiniFaixa
    }
    p := InStr(texto, "`n")
    MiniTexto("MiniVara", Vara "  " Chr(0x2022) "  FischMacro")
    MiniTexto("MiniSessao", TextoSessaoCurta())
    MiniTexto("MiniEtapa", p ? SubStr(texto, 1, p - 1) : texto)
    MiniTexto("MiniDetalhe", p ? SubStr(texto, p + 1) : "")
    b := "  " Chr(0x2022) "  "
    ; ultima linha: as teclas, ou (em amarelo) o aviso de que o Roblox nao ta em tela cheia
    if (Rodando && TelaAviso != "")
        linhaFim := TelaAviso, corFim := "F5C451"
    else
        linhaFim := TeclaLigar (Rodando ? " para" : " come" Chr(0xE7) "a") b TeclaRecarregar " recarrega" b TeclaFechar " fecha" b TeclaMarcas " marcadores" b TeclaPainel " painel", corFim := "5C6474"
    if (corFim != ultCorFim) {
        ultCorFim := corFim
        GuiControl, Mini:+c%corFim%, MiniTeclas
        GuiControl, Mini:MoveDraw, MiniTeclas
    }
    MiniTexto("MiniTeclas", linhaFim)
    if (!MiniVisivel) {
        MiniVisivel := true
        y := A_ScreenHeight - 400                     ; bem acima da faixa que o macro fotografa
        Gui, Mini:Show, NoActivate x10 y%y% w440 h172
        WinSet, Region, 0-0 w440 h172 r16-16, ahk_id %MiniHwnd%   ; cantos redondos
        WinSet, Transparent, 235, ahk_id %MiniHwnd%
    }
}

; Troca o texto de um controle do painelzinho so se mudou.
MiniTexto(ctl, txt) {
    static cache := {}
    if (cache.HasKey(ctl) && cache[ctl] == txt)
        return
    cache[ctl] := txt
    GuiControl, Mini:, %ctl%, %txt%
}

MiniEsconder() {
    global MiniVisivel
    if (MiniVisivel) {
        MiniVisivel := false
        Gui, Mini:Hide
    }
}

; Sessao em uma linha curtinha, pro painelzinho.
TextoSessaoCurta() {
    global Minigames, Parries, Parries2, SJs, Vara, TotensUsados
    ms := SessaoAtualMs(), mins := ms // 60000
    b := "   " Chr(0x2022) "   "
    t := (mins >= 60 ? (mins // 60) "h" Format("{:02}", Mod(mins, 60)) : mins "min") b Minigames " peixes"
    if (ms >= 60000)
        t .= " (" Round(Minigames * 3600000 / ms) "/h)"
    t .= b (Vara = "Oppressor" ? "parries " Parries "+" Parries2 : "SJ " SJs)
    if (TotensUsados)
        t .= b "totens " TotensUsados
    return t
}

; Botao Iniciar: o painel some e aparece o painelzinho no canto (F1 no jogo comeca de verdade).
PainelIniciar:
    if (!AcharRoblox()) {
        Status("Nao achei o Roblox! Abre o jogo e tenta de novo.")
        return
    }
    Armar()
return

; Trocou a vara: pega a tecla especial dessa vara.
PainelVara:
    Vara := CtlVara
    TeclaParry := TeclaDaVara[Vara]
    CtlTecla := NomeDaTecla(TeclaParry)          ; mostra a tecla dessa vara
    PintarChips("Tecla")
    AtualizarAviso()
    SalvarConfig()
return

; Trocou a tecla especial: vale pra vara escolhida.
PainelTecla:
    TeclaParry := TeclaDoNome(CtlTecla)
    TeclaDaVara[Vara] := TeclaParry
    SalvarConfig()
return

; Marcou/desmarcou uma opcao: vale na hora (mesmo com o macro rodando).
PainelOpcao:
    GuiControlGet, CtlDiscordURL, Painel:          ; a caixa do link; o resto vem das chaves e botoezinhos
    UsarParry := CtlParry, UsarParry2 := CtlParry2, UsarSJ := CtlSJ
    ConferirVara := CtlConferir, SlotVara := CtlSlotVara, SlotTroca := CtlSlotTroca
    GravarLog := CtlLog, GravarFlagrantes := CtlFotos
    DiscordURL := Trim(CtlDiscordURL), DiscordAvisos := CtlAvisos, UsarVigia := CtlVigia
    ResumoMin := MinutosDoTexto(CtlResumo), TimerMin := MinutosDoTexto(CtlTimer)
    UsarSundial := CtlSundial, UsarAurora := CtlAurora, ProcurarUpdate := CtlProcurarUpdate
    SlotSundial := CtlSlotSundial, SlotAurora := CtlSlotAurora
    if (MostrarMarcas != CtlMarcas) {
        MostrarMarcas := CtlMarcas
        if (!MostrarMarcas)
            EsconderMarcadores()
    }
    SalvarConfig()
return

; Botao Testar do Discord: manda uma mensagem de teste e mostra se deu certo.
PainelTestarDiscord:
    Gosub, PainelOpcao                       ; pega o link que acabou de colar
    Status("Mandando teste pro Discord...")
    resDiscord := EnviarDiscord("teste: se voce ta lendo isso, os avisos vao chegar aqui!", true)
    if (resDiscord = 204 || resDiscord = 200)
        Status("Discord OK! Olha a mensagem de teste no canal.")
    else
        Status("Nao deu pra mandar pro Discord (" resDiscord "). Confere o link do webhook.")
return

; Fechou a janela: fecha o macro (igual o F3).
PainelGuiClose:
    ExitApp
return

; Avisinho embaixo da vara.
AtualizarAviso() {
    global Vara, VarasProntas
    if (Vara = "Black Fairy")
        txt := "Black Fairy: use a skin padrao e a camera do jeito de sempre (o macro procura o cutelo no meio da tela). Tecla especial = a do Fisch."
    else if (InStr("|" VarasProntas "|", "|" Vara "|"))
        txt := "Use a skin padrao da vara (o macro foi calibrado nela). A tecla especial tem que ser a mesma que voce usa no Fisch."
    else
        txt := Vara ": ainda em construcao (proximo passo). Por enquanto o macro so joga com a Oppressor."
    GuiControl, Painel:, CtlAviso, %txt%
}

; "RButton" -> "Clique direito", "f" -> "F" (nome bonito pro painel).
NomeDaTecla(tecla) {
    if (tecla = "RButton")
        return "Clique direito"
    if (tecla = "Shift")
        return "Shift"
    StringUpper, t, tecla
    return t
}

; O contrario: o nome do painel -> tecla que o AutoHotkey entende.
TeclaDoNome(nome) {
    if (nome = "Clique direito")
        return "RButton"
    if (nome = "Shift")
        return "Shift"
    StringLower, t, nome
    return t
}

; FISCHMACRO-FIM (nao apague esta linha: o atualizador confere que o arquivo veio inteiro)
