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
;  PASSO 12.2: se perder a hotbar de vista, nao desiste pra sempre (volta a olhar no proximo
;              peixe); totens continuam mesmo sem ver a hotbar; confere no canto se o totem
;              fez efeito (2 vezes sem efeito = acabou); procura a moldura numa faixa maior
;  PASSO 13: visual novo -> painel escuro com cartoes, chaves de liga/desliga e botoezinhos
;            de escolha (no lugar das caixinhas e listas); painelzinho do canto virou uma
;            caixinha escura de cantos redondos com o estado colorido (verde/amarelo/cinza)
;  PASSO 13.1: avisa quando o Roblox NAO ta em tela cheia (ex.: 1568x1080 em vez de 1920x1080):
;              o minigame do Fisch muda de tamanho e o macro deixa de enxergar ele
;  PASSO 14: atualizacao automatica -> quando abre, confere no GitHub do Alex se tem versao nova;
;            se tiver, aparece o botao verde "Atualizar" (pergunta antes, guarda a versao antiga)
;  PASSO 15: vara normal -> qualquer vara SEM minigame proprio (a barra branca padrao do Fisch):
;            acha a barra branca, o trilho escuro e o peixe (capsula cinza-azulada); mede a
;            largura da barra sozinho (cada vara tem um tamanho)
;  PASSO 16: visual novo de verdade -> a janela e desenhada pelo proprio macro (GDI+): 3 temas
;            (Fluent, Oceano, Neon) na aba Aparencia, listas que abrem (vara, slots, timer), tecla
;            especial "clica e aperta", cartoes de estatistica, cantos redondos e destaque do mouse
;  Calibrado em tela 1920x1080 (Roblox em tela cheia), com a skin padrao de cada vara.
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

; ---------------- VARA NORMAL (passo 15) ----------------
; O minigame padrao do Fisch (barra branca). Medido no seu video (tela 1920x1080).
N_LinhaT := 916           ; linha do trilho: barra branca, trilho escuro e o peixe
N_LinhaB := 941           ; linha da barra (mais alta que o trilho; aqui as setas ja acabaram)
N_TrilhoE := 575          ; ate onde a ponta esquerda da barra vai (bate na parede)
N_TrilhoD := 1347         ; ate onde a ponta direita vai
N_Larg := []              ; ultimas larguras "limpas" da barra (cada vara tem uma)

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
ListaVaras := "Oppressor|Black Fairy|Normal"     ; varas que aparecem no painel ("Normal" = qualquer vara sem minigame proprio)
VarasProntas := "Oppressor|Black Fairy|Normal"   ; varas que o macro ja sabe jogar
TeclaPadrao := {"Oppressor": "RButton", "Black Fairy": "f", "Normal": "RButton"}   ; tecla especial de cada vara (padrao)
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
VersaoMacro := "16"       ; nome da versao (aparece no painel)
BuildMacro := 16          ; numero da versao: so cresce. O macro compara com o do versao.txt no GitHub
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
Tema := "oceano"          ; PASSO 16: visual do painel ("fluent", "oceano" ou "neon") - muda na aba Aparencia
UsarHover := true         ; botoes acendem quando o mouse passa em cima
UI := "", Paleta := "", Paletas := "", UI_AcaoLabel := "", CtlTema := "", CtlHover := 1, UI_Hook := ""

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
    UI_PedirDesenho()                        ; estatisticas atualizadas
    Status("Pronto! Clica em Iniciar.")
return

AlternarMarcas:
    MostrarMarcas := !MostrarMarcas   ; inverte: mostrando -> escondido, escondido -> mostrando
    if (!MostrarMarcas)
        EsconderMarcadores()
    CtlMarcas := MostrarMarcas ? 1 : 0          ; liga/desliga a chave no painel tambem
    UI_PedirDesenho()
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
        VerMinigame()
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
        VerMinigame()       ; acha barra e peixe (do jeito de cada vara: Oppressor, Black Fairy ou normal)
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
    } else if (Vara = "Normal") {                   ; PASSO 15: linha do trilho ate a linha da barra
        CapY := Round(cy + ch - (1080 - N_LinhaT) * S)
        CapH := Round((N_LinhaB - N_LinhaT) * S) + 1
        TrilhoE := Round((N_TrilhoE - FaixaE) * S)
        TrilhoD := Round((N_TrilhoD - FaixaE) * S)
        N_Larg := []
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
;  VARA NORMAL (PASSO 15) - o minigame padrao do Fisch
; ============================================================
; Serve pra qualquer vara SEM minigame proprio (a barra branca de sempre). Medido no seu video
; (Tidemourner, Cusk Purger, Seraphic Rod e mais uma): o trilho escuro vai de 571 a 1349, a
; barra branca e mais alta que o trilho e o peixe e uma "capsula" cinza-azulada de ~8px.
; O macro olha 2 linhas:
;   linha do trilho (916): barra branca, trilho escuro e o peixe (cinza-azulado)
;   linha da barra  (941): so a barra (aqui as setas da barra ja acabaram)
; Uma coluna conta como barra se for branca em QUALQUER das 2 linhas: as setas so aparecem na
; de cima e o brilho de algumas varas (ex.: o circulo da Seraphic) so na de baixo.
; A largura da barra muda de vara pra vara (Control), entao o macro mede sozinho.
VerNormal() {
    global
    local x, px, r, g, b, mn, mx, n, i, linB, gap, runS, lastB, bestS, bestE, ehW, ehF, ehK
    local Pk, Pkf, cK, cKF, fS, lastF, fw, cands, E, D, w, dentroK, foraN, foraKF, limpo, c, L, melhor

    linB := (CapH - 1) * CapW            ; onde comeca a linha da barra dentro da foto (a do trilho e a 0)
    gap := 18 * S                        ; buraco que ainda conta como a mesma barra (o peixe por cima tem ~12px)
    runS := -1, lastB := -1, bestS := -1, bestE := -1
    Pk := [], Pkf := [], Pk[0] := 0, Pkf[0] := 0, cK := 0, cKF := 0
    fS := -1, lastF := -1, cands := []
    n := TrilhoD - TrilhoE + 1

    x := TrilhoE
    while (x <= TrilhoD + 2) {           ; +2 pixels "de mentira" no fim: fecham o que tiver aberto
        ehW := false, ehF := false, ehK := false
        if (x <= TrilhoD) {
            ; --- linha do trilho ---
            px := NumGet(CapBits + x * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            mn := Min(r, g, b), mx := Max(r, g, b)
            if (mn >= 0xD8)
                ehW := true                                          ; branco = barra
            else if (mx <= 0x70 && mn >= 0x30 && b - r >= 0x0A && b >= 0x4C && g >= r)
                ehF := true                                          ; cinza-azulado = peixe
            else if (mx <= 0x5C)
                ehK := true                                          ; escuro = trilho vazio
            ; --- linha da barra (so precisa saber se e branco) ---
            if (!ehW) {
                px := NumGet(CapBits + (linB + x) * 4, 0, "UInt")
                if (((px >> 16) & 0xFF) >= 0xD8 && ((px >> 8) & 0xFF) >= 0xD8 && (px & 0xFF) >= 0xD8)
                    ehW := true
            }
            cK += ehK, cKF += (ehK || ehF)
            Pk[x - TrilhoE + 1] := cK, Pkf[x - TrilhoE + 1] := cKF   ; contagens acumuladas (pra contar rapido depois)
        }
        ; --- maior pedaco branco (juntando buracos pequenos) = a barra ---
        if (ehW) {
            if (runS < 0)
                runS := x
            else if (x - lastB - 1 > gap) {
                if (lastB - runS > bestE - bestS)
                    bestS := runS, bestE := lastB
                runS := x
            }
            lastB := x
        }
        ; --- pedacinhos cinza-azulados de 4 a 14px = o peixe ---
        if (ehF) {
            if (fS < 0)
                fS := x
            lastF := x
        } else if (fS >= 0 && x - lastF > 1) {
            fw := lastF - fS + 1
            if (fw >= 4 * S && fw <= 14 * S)
                cands.Push((fS + lastF) / 2)
            fS := -1
        }
        x++
    }
    if (runS >= 0 && lastB - runS > bestE - bestS)
        bestS := runS, bestE := lastB

    ; --- e minigame mesmo? barra de tamanho normal, sem trilho escuro dentro e com trilho escuro em volta ---
    MinigameOn := false
    E := bestS, D := bestE, w := D - E + 1
    if (bestS >= 0 && w >= 40 * S && w <= 0.97 * n) {
        dentroK := Pk[D - TrilhoE + 1] - Pk[E - TrilhoE]
        foraN := n - w
        foraKF := cKF - (Pkf[D - TrilhoE + 1] - Pkf[E - TrilhoE])
        MinigameOn := (dentroK <= 0.15 * w && (foraN < 30 * S || foraKF >= 0.6 * foraN))
    }
    CaixaE := -1, CaixaD := -1, CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    if (!MinigameOn) {
        BarraE := -1, BarraD := -1, PeixeX := -1, PeixePerdido := 0, BarraLarg := 0, N_Larg := []
        return false
    }

    ; --- largura de verdade: o peixe em cima da PONTA da barra esconde um pedaco dela ---
    limpo := true
    for i, c in cands
        if (Abs(c - E) <= 16 * S || Abs(c - D) <= 16 * S)
            limpo := false
    if (limpo) {
        N_Larg.Push(w)
        if (N_Larg.Length() > 15)
            N_Larg.RemoveAt(1)
    }
    L := N_Larg.Length() ? Mediana(N_Larg) : w
    if (w < L - 3 * S) {                 ; ficou mais curta que o normal: o peixe ta na ponta
        for i, c in cands {
            if (Abs(c - E) <= 16 * S) {
                E := Max(TrilhoE, D - L + 1)
                break
            }
            if (Abs(c - D) <= 16 * S) {
                D := Min(TrilhoD, E + L - 1)
                break
            }
        }
    }
    BarraE := E, BarraD := D, BarraLarg := D - E + 1

    ; --- peixe: o candidato mais perto de onde ele tava (ele nao "teleporta") ---
    if (PeixeX < 0)
        PeixeX := (BarraE + BarraD) / 2      ; o peixe comeca no meio da barra
    melhor := ""
    for i, c in cands
        if (melhor = "" || Abs(c - PeixeX) < Abs(melhor - PeixeX))
            melhor := c
    if (melhor != "" && (Abs(melhor - PeixeX) <= 80 * S || PeixePerdido >= 10))
        PeixeX := melhor, PeixePerdido := 0
    else
        PeixePerdido++                       ; nao achou: fica com a ultima posicao boa
    return true
}

; Olha a foto do jeito certo pra vara escolhida.
VerMinigame() {
    global Vara
    if (Vara = "Black Fairy")
        return VerBF()       ; PASSO 8: a Black Fairy tem outro visual
    if (Vara = "Normal")
        return VerNormal()   ; PASSO 15: minigame padrao (qualquer vara sem minigame proprio)
    return Ver()             ; Oppressor: acha barra, peixe e caixa do parry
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
    global CaixaE, Parries, UltimaCaixaT, FlagAte, FlagN, Parries2, Ret, Vara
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
    return "ETAPA: " t "`nLancou " Lancamentos "x | Minigames: " Minigames (Vara = "Oppressor" ? " | Parries: " Parries " + 2os: " Parries2 : "")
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
    global Armado, UI
    static ultTexto := ""
    if (texto != ultTexto) {
        ultTexto := texto
        if (IsObject(UI)) {
            UI.status := texto                       ; a linha de status do painel principal
            if (UI_Visivel())
                UI_PedirDesenho()
        }
    }
    if (Armado)
        MiniAtualizar(texto)                    ; painelzinho do canto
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
    else if (Vara = "Black Fairy")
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
        UI_PedirDesenho()                              ; aparece o botao verde no cabecalho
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
    IniRead, v, %ArquivoIni%, Geral, Tema, %Tema%
    if v in fluent,oceano,neon
        Tema := v
    IniRead, v, %ArquivoIni%, Geral, Destaque, % UsarHover ? 1 : 0
    UsarHover := (v = 1)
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
    IniWrite, %Tema%, %ArquivoIni%, Geral, Tema
    IniWrite, % UsarHover ? 1 : 0, %ArquivoIni%, Geral, Destaque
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

; Monta a janela (PASSO 16: desenhada pelo proprio macro, veja UI_Criar).
CriarPainel() {
    UI_Criar()
}

; ============================================================
;  VISUAL NOVO (PASSO 16) - a janela e desenhada pelo proprio macro (GDI+)
; ============================================================
; Em vez de um monte de controles do Windows, a janela e UMA imagem que o macro desenha
; (cartoes, botoes, chaves, textos e icones) e redesenha quando algo muda. Por isso da pra ter
; 3 temas (Fluent, Oceano, Neon), listas que abrem, cantos redondos e destaque com o mouse.
; Os cliques sao "mapeados": cada coisa desenhada guarda o retangulo dela (UI.areas) e o clique
; procura em qual retangulo caiu. So o link do Discord continua sendo uma caixa de texto de
; verdade (por cima da imagem). O painelzinho do canto tambem e desenhado assim.

; ---------------- GDI+: o "pincel" do Windows ----------------
G_Iniciar() {
    static token := 0
    if (token)
        return token
    if !DllCall("GetModuleHandle", "Str", "gdiplus", "Ptr")
        DllCall("LoadLibrary", "Str", "gdiplus", "Ptr")
    VarSetCapacity(si, A_PtrSize = 8 ? 24 : 16, 0)
    NumPut(1, si, 0, "UInt")                        ; versao 1 do GDI+
    DllCall("gdiplus\GdiplusStartup", "UPtr*", token, "Ptr", &si, "Ptr", 0)
    return token
}

G_NovoBitmap(w, h) {
    bmp := 0
    DllCall("gdiplus\GdipCreateBitmapFromScan0", "Int", w, "Int", h, "Int", 0, "Int", 0x26200A, "Ptr", 0, "UPtr*", bmp)
    return bmp
}

G_Graficos(bmp) {
    g := 0
    DllCall("gdiplus\GdipGetImageGraphicsContext", "UPtr", bmp, "UPtr*", g)
    G_Qualidade(g)
    return g
}

G_Qualidade(g) {
    DllCall("gdiplus\GdipSetSmoothingMode", "UPtr", g, "Int", 4)        ; bordas suaves
    DllCall("gdiplus\GdipSetPixelOffsetMode", "UPtr", g, "Int", 4)      ; pixel "no meio" (igual a previa)
    DllCall("gdiplus\GdipSetTextRenderingHint", "UPtr", g, "Int", 4)    ; texto suave
    DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", g, "Int", 7)    ; imagem em alta qualidade
}

G_Pincel(cor) {
    b := 0
    DllCall("gdiplus\GdipCreateSolidFill", "UInt", cor, "UPtr*", b)
    return b
}

G_Rect(ByRef rf, x, y, w, h) {
    VarSetCapacity(rf, 16, 0)
    NumPut(x, rf, 0, "Float"), NumPut(y, rf, 4, "Float"), NumPut(w, rf, 8, "Float"), NumPut(h, rf, 12, "Float")
}

; Degrade de c1 pra c2 (horizontal ou vertical) cobrindo o retangulo.
G_PincelDegrade(x, y, w, h, c1, c2, vertical := false) {
    b := 0
    G_Rect(rf, x, y, Max(w, 1), Max(h, 1))
    DllCall("gdiplus\GdipCreateLineBrushFromRect", "Ptr", &rf, "UInt", c1, "UInt", c2, "Int", vertical ? 1 : 0, "Int", 3, "UPtr*", b)
    return b
}

G_Caneta(cor, larg := 1) {
    p := 0
    DllCall("gdiplus\GdipCreatePen1", "UInt", cor, "Float", larg, "Int", 2, "UPtr*", p)
    return p
}

G_Apagar(pincel := 0, caneta := 0, caminho := 0) {
    if (pincel)
        DllCall("gdiplus\GdipDeleteBrush", "UPtr", pincel)
    if (caneta)
        DllCall("gdiplus\GdipDeletePen", "UPtr", caneta)
    if (caminho)
        DllCall("gdiplus\GdipDeletePath", "UPtr", caminho)
}

; Caminho de um retangulo de cantos redondos.
G_CaminhoRR(x, y, w, h, r) {
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 0, "UPtr*", p)
    r := Min(r, w / 2, h / 2)
    if (r < 0.5) {
        DllCall("gdiplus\GdipAddPathRectangle", "UPtr", p, "Float", x, "Float", y, "Float", w, "Float", h)
        return p
    }
    d := r * 2
    DllCall("gdiplus\GdipAddPathArc", "UPtr", p, "Float", x + w - d, "Float", y, "Float", d, "Float", d, "Float", 270, "Float", 90)
    DllCall("gdiplus\GdipAddPathArc", "UPtr", p, "Float", x + w - d, "Float", y + h - d, "Float", d, "Float", d, "Float", 0, "Float", 90)
    DllCall("gdiplus\GdipAddPathArc", "UPtr", p, "Float", x, "Float", y + h - d, "Float", d, "Float", d, "Float", 90, "Float", 90)
    DllCall("gdiplus\GdipAddPathArc", "UPtr", p, "Float", x, "Float", y, "Float", d, "Float", d, "Float", 180, "Float", 90)
    DllCall("gdiplus\GdipClosePathFigure", "UPtr", p)
    return p
}

; Pinta um retangulo redondo com uma cor (ARGB).
G_RR(g, cor, x, y, w, h, r) {
    if !(cor >> 24)
        return                                      ; cor 100% transparente: nada pra pintar
    p := G_CaminhoRR(x, y, w, h, r), b := G_Pincel(cor)
    DllCall("gdiplus\GdipFillPath", "UPtr", g, "UPtr", b, "UPtr", p)
    G_Apagar(b, 0, p)
}

; Pinta um retangulo redondo com degrade.
G_RRDegrade(g, c1, c2, x, y, w, h, r, vertical := false) {
    p := G_CaminhoRR(x, y, w, h, r), b := G_PincelDegrade(x, y, w, h, c1, c2, vertical)
    DllCall("gdiplus\GdipFillPath", "UPtr", g, "UPtr", b, "UPtr", p)
    G_Apagar(b, 0, p)
}

; Contorno de um retangulo redondo (1px fica certinho no meio do pixel).
G_Borda(g, cor, x, y, w, h, r, larg := 1) {
    if !(cor >> 24)
        return
    m := larg / 2
    p := G_CaminhoRR(x + m, y + m, w - larg, h - larg, r), c := G_Caneta(cor, larg)
    DllCall("gdiplus\GdipDrawPath", "UPtr", g, "UPtr", c, "UPtr", p)
    G_Apagar(0, c, p)
}

G_Bola(g, cor, cx, cy, raio) {
    b := G_Pincel(cor)
    DllCall("gdiplus\GdipFillEllipse", "UPtr", g, "UPtr", b, "Float", cx - raio, "Float", cy - raio, "Float", raio * 2, "Float", raio * 2)
    G_Apagar(b)
}

G_Circulo(g, cor, cx, cy, raio, larg := 1) {
    c := G_Caneta(cor, larg)
    DllCall("gdiplus\GdipDrawEllipse", "UPtr", g, "UPtr", c, "Float", cx - raio, "Float", cy - raio, "Float", raio * 2, "Float", raio * 2)
    G_Apagar(0, c)
}

G_Linha(g, cor, x1, y1, x2, y2, larg := 1) {
    c := G_Caneta(cor, larg)
    DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", x1, "Float", y1, "Float", x2, "Float", y2)
    G_Apagar(0, c)
}

; "Brilho" (neon) ou "sombra": varios retangulos redondos crescendo, cada vez mais fracos.
G_Aura(g, cor, x, y, w, h, r, passos := 5, dy := 0) {
    a := (cor >> 24) & 0xFF, rgb := cor & 0xFFFFFF
    Loop, % passos
    {
        k := passos - A_Index + 1                  ; do maior (mais fraco) pro menor
        al := Round(a * (A_Index / passos) / passos * 1.6)
        G_RR(g, (Min(al, 255) << 24) | rgb, x - k, y - k + dy, w + 2 * k, h + 2 * k, r + k)
    }
}

; Mancha redonda de luz (de cor forte no meio pra transparente na borda).
G_Luz(g, cor, cx, cy, raio) {
    a := ((cor >> 24) & 0xFF) / 255, rgb := cor & 0xFFFFFF, n := 28
    passo := 1 - (1 - a) ** (1 / n)               ; cada anel soma um pouquinho (o meio chega em "a")
    al := Max(1, Round(passo * 255))
    b := G_Pincel((al << 24) | rgb)
    Loop, %n%
    {
        rr := raio * (1 - (A_Index - 1) / n)
        DllCall("gdiplus\GdipFillEllipse", "UPtr", g, "UPtr", b, "Float", cx - rr, "Float", cy - rr, "Float", rr * 2, "Float", rr * 2)
    }
    G_Apagar(b)
}

; ---------------- texto ----------------
; peso: "normal", "semi" (Segoe UI Semibold), "negrito" ou "mono" (Consolas)
G_Fonte(peso, tam) {
    static fam := {}, fts := {}
    k := peso "|" tam
    if (fts.HasKey(k))
        return fts[k]
    nome := (peso = "semi") ? "Segoe UI Semibold" : (peso = "mono") ? "Consolas" : "Segoe UI"
    if (!fam.HasKey(nome)) {
        f := 0
        DllCall("gdiplus\GdipCreateFontFamilyFromName", "WStr", nome, "Ptr", 0, "UPtr*", f)
        if (!f)                                      ; Windows sem essa fonte: usa a Segoe UI
            DllCall("gdiplus\GdipCreateFontFamilyFromName", "WStr", "Segoe UI", "Ptr", 0, "UPtr*", f)
        if (!f)
            DllCall("gdiplus\GdipGetGenericFontFamilySansSerif", "UPtr*", f)
        fam[nome] := f
    }
    ft := 0
    DllCall("gdiplus\GdipCreateFont", "UPtr", fam[nome], "Float", tam, "Int", (peso = "negrito") ? 1 : 0, "Int", 2, "UPtr*", ft)
    fts[k] := ft
    return ft
}

; Jeito de escrever: alinhamento (0 esq, 1 centro, 2 dir), centralizar na altura, quebrar linha, "..." no fim.
G_Formato(alin, vcentro, quebra, cortar) {
    static fmts := {}
    k := alin "|" vcentro "|" quebra "|" cortar
    if (fmts.HasKey(k))
        return fmts[k]
    base := 0, fmt := 0
    DllCall("gdiplus\GdipStringFormatGetGenericTypographic", "UPtr*", base)   ; sem "folga" em volta do texto
    DllCall("gdiplus\GdipCloneStringFormat", "UPtr", base, "UPtr*", fmt)
    flags := (quebra ? 0 : 0x1000) | (cortar ? 0 : 0x4000) | 0x800       ; sem quebra / sem cortar / conta espacos
    if (quebra && cortar)
        flags |= 0x2000                             ; so mostra linhas inteiras (a ultima nao fica cortada no meio)
    DllCall("gdiplus\GdipSetStringFormatFlags", "UPtr", fmt, "Int", flags)
    DllCall("gdiplus\GdipSetStringFormatAlign", "UPtr", fmt, "Int", alin)
    DllCall("gdiplus\GdipSetStringFormatLineAlign", "UPtr", fmt, "Int", vcentro ? 1 : 0)
    if (cortar)
        DllCall("gdiplus\GdipSetStringFormatTrimming", "UPtr", fmt, "Int", 3)
    fmts[k] := fmt
    return fmt
}

; Escreve o texto dentro da caixa (x, y, w, h).
G_Texto(g, txt, x, y, w, h, tam, cor, peso := "normal", alin := 0, vcentro := true, quebra := false, cortar := false) {
    if (txt = "")
        return
    G_Rect(rf, x, y, w, h)
    b := G_Pincel(cor)
    DllCall("gdiplus\GdipDrawString", "UPtr", g, "WStr", txt, "Int", -1, "UPtr", G_Fonte(peso, tam), "Ptr", &rf
        , "UPtr", G_Formato(alin, vcentro, quebra, cortar), "UPtr", b)
    G_Apagar(b)
}

; Largura (px) que o texto ocupa.
G_Largura(g, txt, tam, peso := "normal") {
    if (txt = "")
        return 0
    G_Rect(rf, 0, 0, 10000, 1000)
    VarSetCapacity(fora, 16, 0)
    DllCall("gdiplus\GdipMeasureString", "UPtr", g, "WStr", txt, "Int", -1, "UPtr", G_Fonte(peso, tam), "Ptr", &rf
        , "UPtr", G_Formato(0, false, false, false), "Ptr", &fora, "Ptr", 0, "Ptr", 0)
    return NumGet(fora, 8, "Float")
}

; ---------------- icones ----------------
; Os icones (Lucide, licenca ISC) vem em 3 "folhas" (14, 16 e 18 px), brancos com transparencia.
; Pra pintar de outra cor, o GDI+ troca o branco pela cor (matriz de cor).
G_BitmapDeBase64(b64) {
    n := 0
    if !DllCall("crypt32\CryptStringToBinaryW", "Str", b64, "UInt", 0, "UInt", 1, "Ptr", 0, "UInt*", n, "Ptr", 0, "Ptr", 0)
        return 0
    VarSetCapacity(buf, n, 0)
    DllCall("crypt32\CryptStringToBinaryW", "Str", b64, "UInt", 0, "UInt", 1, "Ptr", &buf, "UInt*", n, "Ptr", 0, "Ptr", 0)
    st := DllCall("shlwapi\SHCreateMemStream", "Ptr", &buf, "UInt", n, "Ptr")
    if (!st)
        return 0
    bmp := 0, copia := 0, w := 0, h := 0
    DllCall("gdiplus\GdipCreateBitmapFromStream", "Ptr", st, "UPtr*", bmp)
    if (bmp) {
        DllCall("gdiplus\GdipGetImageWidth", "UPtr", bmp, "UInt*", w)
        DllCall("gdiplus\GdipGetImageHeight", "UPtr", bmp, "UInt*", h)
        ; copia pra um bitmap "de verdade" (assim ele nao depende mais do stream)
        DllCall("gdiplus\GdipCloneBitmapAreaI", "Int", 0, "Int", 0, "Int", w, "Int", h, "Int", 0x26200A, "UPtr", bmp, "UPtr*", copia)
        DllCall("gdiplus\GdipDisposeImage", "UPtr", bmp)
    }
    ObjRelease(st)
    return copia
}

G_CorDoIcone(cor) {
    static cache := {}
    if (cache.HasKey(cor))
        return cache[cor]
    VarSetCapacity(cm, 100, 0)                      ; matriz 5x5: R,G,B viram a cor e o A fica multiplicado
    NumPut(((cor >> 24) & 0xFF) / 255, cm, 72, "Float")      ; [3][3]
    NumPut(((cor >> 16) & 0xFF) / 255, cm, 80, "Float")      ; [4][0]
    NumPut(((cor >> 8) & 0xFF) / 255, cm, 84, "Float")       ; [4][1]
    NumPut((cor & 0xFF) / 255, cm, 88, "Float")              ; [4][2]
    NumPut(1, cm, 96, "Float")                               ; [4][4]
    ia := 0
    DllCall("gdiplus\GdipCreateImageAttributes", "UPtr*", ia)
    DllCall("gdiplus\GdipSetImageAttributesColorMatrix", "UPtr", ia, "Int", 1, "Int", 1, "Ptr", &cm, "Ptr", 0, "Int", 0)
    cache[cor] := ia
    return ia
}

; Desenha o icone "nome" (tam = 14, 16 ou 18) com a cor.
G_Icone(g, nome, x, y, tam, cor) {
    global UI
    mapa := UI_IconeIndice()
    idx := mapa[nome]
    folha := UI.folhas[tam]
    if (idx = "" || !folha)
        return
    cel := tam + 4                                  ; cada icone tem 2px de borda transparente
    DllCall("gdiplus\GdipDrawImageRectRect", "UPtr", g, "UPtr", folha, "Float", Round(x), "Float", Round(y), "Float", tam, "Float", tam
        , "Float", idx * cel + 2, "Float", 2, "Float", tam, "Float", tam, "Int", 2, "UPtr", G_CorDoIcone(cor), "Ptr", 0, "Ptr", 0)
}

; ---------------- janela ----------------
UI_Criar() {
    global
    local i, t, f, r
    G_Iniciar()
    UI := {w: 900, h: 640, areas: [], hover: "", menu: "", ancora: {}, esperando: false, espT: 0, folhas: {}
        , status: "Pronto! Clica em Iniciar.", fundo: 0}
    Paletas := UI_Paletas()
    if (!Paletas.HasKey(Tema))
        Tema := "oceano"
    Paleta := Paletas[Tema]
    for i, t in [14, 16, 18]
        UI.folhas[t] := G_BitmapDeBase64(UI_FolhaB64(t))
    UI.bmp := G_NovoBitmap(UI.w, UI.h), UI.g := G_Graficos(UI.bmp)
    UI_FazerFundo()

    Gui, Painel:New, -Caption +MinimizeBox -DPIScale +HwndPainelHwnd, FischMacro
    Gui, Painel:Margin, 0, 0
    Gui, Painel:Color, % UI_Hex(Paleta.bg1), % UI_Hex(Paleta.bg1)
    ; a "tela" onde tudo e desenhado (0xE = imagem; 0x4000000 = nao pinta por cima da caixa do Discord)
    Gui, Painel:Add, Picture, % "x0 y0 w" UI.w " h" UI.h " 0xE +0x4000000 HwndUI_Pic"
    ; a caixa do link do Discord (a unica caixa de texto de verdade; so aparece na aba Extras)
    f := Max(7, Round(10 * 96 / A_ScreenDPI))
    Gui, Painel:Font, % "s" f " c" UI_Hex(Paleta.txt), Segoe UI
    Gui, Painel:Add, Edit, x240 y198 w492 h20 -E0x200 Password vCtlDiscordURL gPainelOpcao HwndUI_Edit Hidden, %DiscordURL%
    DllCall("SetWindowPos", "Ptr", UI_Edit, "Ptr", 0, "Int", 0, "Int", 0, "Int", 0, "Int", 0, "UInt", 0x13)   ; poe a caixa por cima
    UI.pic := UI_Pic, UI.edit := UI_Edit

    ; valores salvos -> o que o painel mostra
    CtlConferir := ConferirVara ? 1 : 0, CtlParry := UsarParry ? 1 : 0, CtlParry2 := UsarParry2 ? 1 : 0
    CtlSJ := UsarSJ ? 1 : 0, CtlMarcas := MostrarMarcas ? 1 : 0, CtlLog := GravarLog ? 1 : 0
    CtlFotos := GravarFlagrantes ? 1 : 0, CtlAvisos := DiscordAvisos ? 1 : 0, CtlVigia := UsarVigia ? 1 : 0
    CtlSundial := UsarSundial ? 1 : 0, CtlAurora := UsarAurora ? 1 : 0, CtlProcurarUpdate := ProcurarUpdate ? 1 : 0
    CtlHover := UsarHover ? 1 : 0
    CtlVara := Vara, CtlTecla := NomeDaTecla(TeclaParry), CtlSlotVara := SlotVara, CtlSlotTroca := SlotTroca
    CtlResumo := TextoDosMinutos(ResumoMin), CtlTimer := TextoDosMinutos(TimerMin)
    CtlSlotSundial := SlotSundial, CtlSlotAurora := SlotAurora

    OnMessage(0x201, "UI_WM_LBUTTONDOWN")
    OnMessage(0x203, "UI_WM_LBUTTONDOWN")           ; clique duplo rapido conta como clique tambem
    OnMessage(0x200, "UI_WM_MOUSEMOVE")
    OnMessage(0x2A3, "UI_WM_MOUSELEAVE")
    OnMessage(0x20, "UI_WM_SETCURSOR")

    UI_Desenhar()
    Gui, Painel:Show, % "w" UI.w " h" UI.h, FischMacro
    UI_Cantos()
}

; Cantos redondos: no Windows 11 o proprio Windows arredonda (bonito, sem serrilhado);
; no Windows 10 corta a janela com uma "regiao" redonda.
UI_Cantos() {
    global PainelHwnd, Paleta
    ver := StrSplit(A_OSVersion, ".")
    if (ver.Length() >= 3 && ver[3] >= 22000) {    ; Windows 11
        DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", PainelHwnd, "UInt", 33, "Int*", 2, "UInt", 4)
        c := Paleta.cardBd                       ; bordinha da janela na cor do tema (0x00BBGGRR)
        DllCall("dwmapi\DwmSetWindowAttribute", "Ptr", PainelHwnd, "UInt", 34, "UInt*", ((c & 0xFF) << 16) | (c & 0xFF00) | ((c >> 16) & 0xFF), "UInt", 4)
    } else
        WinSet, Region, 0-0 w900 h640 r20-20, ahk_id %PainelHwnd%
}

; ARGB -> "RRGGBB" (pro Gui Color/Font do AutoHotkey)
UI_Hex(cor) {
    return Format("{:06X}", cor & 0xFFFFFF)
}

; Fundo do tema (degrade + enfeites). Desenhado 1 vez e guardado (UI.fundo).
UI_FazerFundo() {
    global UI, Paleta
    if (UI.fundo)
        DllCall("gdiplus\GdipDisposeImage", "UPtr", UI.fundo)
    bmp := G_NovoBitmap(UI.w, UI.h), g := G_Graficos(bmp)
    b := G_PincelDegrade(0, 0, UI.w, UI.h, Paleta.bg1, Paleta.bg2, true)
    DllCall("gdiplus\GdipFillRectangle", "UPtr", g, "UPtr", b, "Float", 0, "Float", 0, "Float", UI.w, "Float", UI.h)
    G_Apagar(b)
    if (Paleta.deco = "fluent") {
        G_Luz(g, Paleta.tint, 120, 0, 520)
    } else if (Paleta.deco = "oceano") {
        G_Luz(g, 0x590FA3B1, 80, 660, 420)
        G_Luz(g, 0x2E2F8CFF, 860, -40, 360)
        Loop, 7                                    ; ondinhas la embaixo
        {
            k := A_Index - 1, yb := 520 + k * 17, n := Ceil(UI.w / 10) + 2
            VarSetCapacity(pts, n * 8, 0)
            Loop, %n%
            {
                x := (A_Index - 1) * 10
                NumPut(x, pts, (A_Index - 1) * 8, "Float")
                NumPut(yb + 6 * Sin(x / 70 + k * 1.3), pts, (A_Index - 1) * 8 + 4, "Float")
            }
            al := Round((0.035 + 0.01 * Mod(k, 3)) * 255)
            c := G_Caneta((al << 24) | 0x7FE9F0, 1.4)
            DllCall("gdiplus\GdipDrawLines", "UPtr", g, "UPtr", c, "Ptr", &pts, "Int", n)
            G_Apagar(0, c)
        }
        Random, , 7                                ; sempre as mesmas bolhinhas
        Loop, 26
        {
            Random, bx, 20.0, 880.0
            Random, by, 120.0, 620.0
            Random, br, 1.5, 6.0
            Random, al, 13, 36
            G_Circulo(g, (al << 24) | 0xBFF6FF, bx, by, br)
        }
    } else if (Paleta.deco = "neon") {
        G_Luz(g, 0x387C3AED, 900, 0, 520)
        G_Luz(g, 0x1FEC4899, 0, 640, 420)
        c := G_Caneta(0x05FFFFFF, 1)              ; gradinha bem fraquinha
        x := 0
        while (x < UI.w) {
            DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", x + 0.5, "Float", 0, "Float", x + 0.5, "Float", UI.h)
            x += 28
        }
        x := 0
        while (x < UI.h) {
            DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", 0, "Float", x + 0.5, "Float", UI.w, "Float", x + 0.5)
            x += 28
        }
        G_Apagar(0, c)
    }
    G_Linha(g, 0x0FFFFFFF, 0, 64.5, UI.w, 64.5)   ; linha embaixo do cabecalho
    DllCall("gdiplus\GdipDeleteGraphics", "UPtr", g)
    UI.fundo := bmp
}

; Troca de tema (aba Aparencia): refaz o fundo e as cores da caixa do Discord.
UI_TrocarTema(nome) {
    global
    local f
    Tema := nome, Paleta := Paletas[Tema], CtlTema := Tema
    UI_FazerFundo()
    Gui, Painel:Color, % UI_Hex(Paleta.bg1), % UI_Hex(Paleta.bg1)
    GuiControl, % "Painel:+c" UI_Hex(Paleta.txt), CtlDiscordURL
    UI_Cantos()
    SalvarConfig()
    UI_Desenhar()
    MiniForcar()
}

; Pede um redesenho (junta varios pedidos seguidos num so).
UI_PedirDesenho() {
    SetTimer, UI_DesenharAgora, -15
}

UI_DesenharAgora:
    UI_Desenhar()
return

; A janela ta aparecendo? (escondida = nem desenha)
UI_Visivel() {
    global PainelHwnd
    return PainelHwnd && DllCall("IsWindowVisible", "Ptr", PainelHwnd)
}

; Desenha a janela inteira e joga na tela.
UI_Desenhar() {
    global UI, AbaAtual, Paleta
    if (!UI.bmp)
        return
    g := UI.g
    UI.areas := [], UI.ancora := {}
    DllCall("gdiplus\GdipDrawImageRectI", "UPtr", g, "UPtr", UI.fundo, "Int", 0, "Int", 0, "Int", UI.w, "Int", UI.h)
    UI_Cabecalho(g)
    UI_Menu(g)
    if (AbaAtual = "Vara")
        UI_AbaVara(g)
    else if (AbaAtual = "Minigame")
        UI_AbaMinigame(g)
    else if (AbaAtual = "Extras")
        UI_AbaExtras(g)
    else if (AbaAtual = "Totens")
        UI_AbaTotens(g)
    else if (AbaAtual = "Aparencia")
        UI_AbaAparencia(g)
    else
        UI_AbaAjuda(g)
    UI_Rodape(g)
    if (UI.menu != "")
        UI_Lista(g)
    UI_Mostrar()
    UI_AjustarDiscord()
}

; Copia o desenho pro controle de imagem da janela.
UI_Mostrar() {
    global UI
    hbm := 0
    DllCall("gdiplus\GdipCreateHBITMAPFromBitmap", "UPtr", UI.bmp, "UPtr*", hbm, "UInt", 0xFF000000)
    velho := DllCall("SendMessage", "Ptr", UI.pic, "UInt", 0x172, "Ptr", 0, "Ptr", hbm, "Ptr")    ; STM_SETIMAGE
    if (velho)
        DllCall("DeleteObject", "Ptr", velho)
    atual := DllCall("SendMessage", "Ptr", UI.pic, "UInt", 0x173, "Ptr", 0, "Ptr", 0, "Ptr")      ; STM_GETIMAGE
    if (atual != hbm)                               ; o controle fez uma copia: a nossa nao serve mais
        DllCall("DeleteObject", "Ptr", hbm)
}

; Guarda um pedaco clicavel.
UI_Area(id, x, y, w, h) {
    global UI
    UI.areas.Push([id, x, y, w, h])
}

UI_AcharArea(x, y) {
    global UI
    i := UI.areas.Length()
    while (i >= 1) {                                ; de tras pra frente: o que foi desenhado por cima ganha
        a := UI.areas[i]
        if (x >= a[2] && x < a[2] + a[4] && y >= a[3] && y < a[3] + a[5])
            return a[1]
        i--
    }
    return ""
}

UI_Em(id) {
    global UI, UsarHover
    return UsarHover && UI.hover = id && id != ""
}

; ---------------- pecas ----------------
UI_Raio() {
    global Paleta
    return (Paleta.raio > 8) ? 8 : 6
}

; Cartao (fundo de cada linha/bloco).
UI_Card(g, x, y, w, h, cor := "") {
    global Paleta
    r := Paleta.raio
    if (!Paleta.vidro)
        G_Aura(g, 0x40000000, x, y, w, h, r, 4, 3)   ; sombrinha
    G_RR(g, (cor = "") ? Paleta.card : cor, x, y, w, h, r)
    if (Paleta.cardHi >> 24)                       ; brilho do vidro em cima
        G_RRDegrade(g, Paleta.cardHi, 0x00FFFFFF, x, y, w, h, r, true)
    G_Borda(g, Paleta.cardBd, x, y, w, h, r)
}

UI_Tile(g, x, y, icone, tam := 36) {
    global Paleta
    G_RR(g, Paleta.tile, x, y, tam, tam, (Paleta.raio > 8) ? 9 : 6)
    G_Icone(g, icone, x + (tam - 18) / 2, y + (tam - 18) / 2, 18, Paleta.tileIc)
}

; Linha de opcao: cartao + iconezinho + titulo + explicacao. id = clicavel inteira (chaves).
UI_Linha(g, y, h, icone, titulo, desc, id := "") {
    global Paleta
    x0 := 212, w := 664
    UI_Card(g, x0, y, w, h)
    if (id != "") {
        UI_Area(id, x0, y, w, h)
        if (UI_Em(id))
            G_RR(g, Paleta.hover, x0, y, w, h, Paleta.raio)
    }
    if (h >= 60) {
        UI_Tile(g, x0 + 16, y + 13, icone, 36)
        G_Texto(g, titulo, x0 + 66, y + 11, 420, 22, 14, Paleta.txt, "semi")
        G_Texto(g, desc, x0 + 66, y + 32, 440, 18, 11.5, Paleta.mut, "normal", 0, true, false, true)
    } else {                                        ; linha baixinha (abas com 6 opcoes)
        UI_Tile(g, x0 + 14, y + (h - 32) / 2, icone, 32)
        G_Texto(g, titulo, x0 + 60, y + 7, 420, 21, 13.5, Paleta.txt, "semi")
        G_Texto(g, desc, x0 + 60, y + 27, 440, 17, 11, Paleta.mut, "normal", 0, true, false, true)
    }
}

; Pinta com a cor de destaque (degrade nos temas com 2 cores).
UI_Destaque(g, x, y, w, h, r) {
    global Paleta
    if (Paleta.brilho)
        G_Aura(g, (0x70 << 24) | (Paleta.acc & 0xFFFFFF), x, y, w, h, r, 6)
    if (Paleta.acc = Paleta.acc2)
        G_RR(g, Paleta.acc, x, y, w, h, r)
    else
        G_RRDegrade(g, Paleta.acc, Paleta.acc2, x, y, w, h, r)
}

UI_CorIconeAcesa() {
    global Paleta
    return (Paleta.acc = Paleta.acc2) ? Paleta.acc : Paleta.tileIc
}

; Chave liga/desliga.
UI_Toggle(g, x, y, ligado) {
    global Paleta
    if (Paleta.toggleWin) {                         ; igual a do Windows 11
        if (ligado) {
            G_RR(g, Paleta.acc, x, y, 40, 20, 10)
            G_Bola(g, 0xFF000000, x + 30, y + 10, 6)
        } else {
            G_Borda(g, 0xFF9A9A9A, x, y, 40, 20, 10)
            G_Bola(g, 0xFFCFCFCF, x + 10, y + 10, 6)
        }
        return
    }
    if (ligado) {
        UI_Destaque(g, x, y, 44, 24, 12)
        G_Bola(g, 0xFFFFFFFF, x + 32, y + 12, 8.5)
    } else {
        G_RR(g, Paleta.chip, x, y, 44, 24, 12)
        G_Borda(g, Paleta.chipBd, x, y, 44, 24, 12)
        G_Bola(g, Paleta.mut, x + 12, y + 12, 8.5)
    }
}

UI_LarguraToggle() {
    global Paleta
    return Paleta.toggleWin ? 40 : 44
}

UI_AlturaToggle() {
    global Paleta
    return Paleta.toggleWin ? 20 : 24
}

; Chave na direita da linha (a linha inteira e clicavel).
UI_LinhaToggle(g, y, h, icone, titulo, desc, nome) {
    UI_Linha(g, y, h, icone, titulo, desc, "tgl:" nome)
    UI_Toggle(g, 876 - 16 - UI_LarguraToggle(), y + (h - UI_AlturaToggle()) / 2, UI_LerCtl(nome))
}

; Caixinha que abre uma lista (vara, slot, resumo, timer).
UI_Select(g, x, y, w, h, icone, rotulo, nome) {
    global Paleta, UI
    id := "sel:" nome, aberto := (UI.menu = nome), r := UI_Raio()
    UI_Area(id, x, y, w, h)
    UI.ancora[nome] := [x, y, w, h]
    G_RR(g, Paleta.segBg, x, y, w, h, r)
    if (aberto)
        G_Borda(g, Paleta.acc, x, y, w, h, r, 1.5)
    else
        G_Borda(g, UI_Em(id) ? Paleta.accMeio : Paleta.chipBd, x, y, w, h, r)
    tx := x + 12
    if (icone != "") {
        G_Icone(g, icone, x + 12, y + (h - 16) / 2, 16, Paleta.tileIc)
        tx := x + 36
    }
    G_Texto(g, rotulo, tx, y, w - (tx - x) - 32, h, 13, Paleta.txt, "semi", 0, true, false, true)
    G_Icone(g, aberto ? "chevron-up" : "chevron-down", x + w - 28, y + (h - 16) / 2, 16, Paleta.mut)
}

; Botao. estilo: "acc" (cheio, cor de destaque), "sec" (clarinho) ou "verde" (atualizar).
UI_Botao(g, x, y, w, h, rotulo, icone, id, estilo := "acc", tam := 13) {
    global Paleta
    UI_Area(id, x, y, w, h)
    r := Paleta.toggleWin ? 6 : ((estilo = "acc" || estilo = "verde") ? h / 2 : 7)
    if (estilo = "acc") {
        UI_Destaque(g, x, y, w, h, r)
        corTxt := Paleta.btnTxt
    } else if (estilo = "verde") {
        G_RRDegrade(g, 0xFF1F9D5C, 0xFF2BB673, x, y, w, h, r)
        corTxt := 0xFFFFFFFF
    } else {
        G_RR(g, Paleta.accFraco, x, y, w, h, r)
        corTxt := UI_CorIconeAcesa()
    }
    if (UI_Em(id))
        G_RR(g, 0x1FFFFFFF, x, y, w, h, r)
    lt := G_Largura(g, rotulo, tam, "semi")
    tot := lt + (icone != "" ? 24 : 0)
    x1 := x + (w - tot) / 2
    if (icone != "") {
        G_Icone(g, icone, x1, y + (h - 16) / 2, 16, corTxt)
        x1 += 24
    }
    G_Texto(g, rotulo, x1 - 1, y, lt + 4, h, tam, corTxt, "semi")
}

; Tecla com "relevo" (mostra a tecla especial).
UI_Teclinha(g, x, y, w, h, rotulo, tam := 12.5) {
    global Paleta
    G_RR(g, Paleta.chipBd, x, y + 3, w, h, 7)
    G_RR(g, Paleta.chip, x, y, w, h, 7)
    G_Borda(g, Paleta.chipBd, x, y, w, h, 7)
    G_Texto(g, rotulo, x, y, w, h, tam, Paleta.txt, "semi", 1)
}

; ---------------- cabecalho e menu ----------------
UI_Cabecalho(g) {
    global Paleta, VersaoMacro, UpdNovo, UpdVersao, Armado
    G_RRDegrade(g, Paleta.logo1, Paleta.logo2, 20, 14, 34, 34, (Paleta.raio > 8) ? 10 : 7)
    if (Paleta.brilho)
        G_Aura(g, (0x40 << 24) | (Paleta.acc & 0xFFFFFF), 20, 14, 34, 34, 10, 6)
    G_Icone(g, "fishing-rod", 28, 22, 18, Paleta.logoIc)
    G_Texto(g, "FischMacro", 66, 12, 200, 28, 19, Paleta.txt, "semi")
    lt := G_Largura(g, "FischMacro", 19, "semi")
    px := 66 + lt + 10
    G_RR(g, Paleta.accFraco, px, 19, 40, 20, 10)
    G_Texto(g, "v" VersaoMacro, px, 19, 40, 20, 11, UI_CorIconeAcesa(), "semi", 1)
    G_Texto(g, "Oppressor, Black Fairy e varas normais", 67, 39, 400, 16, 10.5, Paleta.dim)
    UI_Area("arrastar", 0, 0, 900, 64)              ; segurar no cabecalho arrasta a janela
    if (UpdNovo)
        UI_Botao(g, 500, 14, 156, 36, "Atualizar pra v" UpdVersao, "download", "btn:PainelAtualizar", "verde", 12.5)
    UI_Botao(g, 668, 14, 136, 36, "Iniciar", "play", "btn:PainelIniciar", "acc", 13.5)
    ; minimizar e fechar
    UI_Area("min", 816, 14, 36, 36)
    if (UI_Em("min"))
        G_RR(g, 0x14FFFFFF, 816, 14, 36, 36, 8)
    G_Icone(g, "minus", 825, 23, 18, Paleta.mut)
    UI_Area("fechar", 852, 14, 36, 36)
    if (UI_Em("fechar"))
        G_RR(g, Paleta.perigo, 852, 14, 36, 36, 8)
    G_Icone(g, "x", 861, 23, 18, UI_Em("fechar") ? 0xFFFFFFFF : Paleta.mut)
}

UI_Menu(g) {
    global Paleta, AbaAtual, TeclaLigar, TeclaPainel
    itens := [["Vara", "fishing-rod", "Vara"], ["Minigame", "swords", "Minigame"], ["Extras", "zap", "Extras"]
        , ["Totens", "moon-star", "Totens"], ["Aparencia", "palette", "Aparência"], ["Ajuda", "info", "Ajuda"]]
    y := 80
    for i, it in itens {
        sel := (it[1] = AbaAtual), id := "nav:" it[1]
        UI_Area(id, 12, y, 180, 40)
        if (sel) {
            G_RR(g, Paleta.navSel, 12, y, 180, 40, UI_Raio())
            UI_Destaque(g, 12, y + 12, 3, 16, 1.5)
        } else if (UI_Em(id))
            G_RR(g, Paleta.hover, 12, y, 180, 40, UI_Raio())
        G_Icone(g, it[2], 30, y + 11, 18, sel ? UI_CorIconeAcesa() : Paleta.navMut)
        G_Texto(g, it[3], 60, y, 125, 40, 13.5, sel ? Paleta.navTxt : Paleta.navMut, sel ? "semi" : "normal")
        y += 46
    }
    G_Texto(g, NomeDaTecla(TeclaLigar) "   começa / para", 24, 584, 170, 16, 10.5, Paleta.dim)
    G_Texto(g, NomeDaTecla(TeclaPainel) "   volta pra cá", 24, 602, 170, 16, 10.5, Paleta.dim)
}

UI_Titulo(g, titulo, frase) {
    global Paleta
    G_Texto(g, titulo, 212, 74, 600, 32, 22, Paleta.txt, "semi")
    G_Texto(g, frase, 213, 107, 640, 18, 12, Paleta.mut)
}

; ---------------- estatisticas e status (embaixo, em todas as abas) ----------------
UI_Rodape(g) {
    global Paleta, Minigames, Lancamentos, Parries, Parries2, SJs, Vara, UI, Rodando, TelaAviso
    ms := SessaoAtualMs(), mins := ms // 60000
    tempo := (mins >= 60) ? (mins // 60) "h" Format("{:02}", Mod(mins, 60)) : mins "min"
    porHora := (ms >= 60000) ? Round(Minigames * 3600000 / ms) : "-"
    if (Vara = "Oppressor")
        quarto := ["shield", "Parries", Parries " + " Parries2]
    else if (Vara = "Black Fairy")
        quarto := ["sparkles", "Soul Judgement", SJs]
    else
        quarto := ["mouse-pointer-click", "Lançou", Lancamentos]
    dados := [["clock", "Tempo", tempo], ["fish", "Peixes", Minigames], ["gauge", "Por hora", porHora], quarto]
    cw := (664 - 3 * 8) / 4
    for i, d in dados {
        x := 212 + (i - 1) * (cw + 8)
        UI_Card(g, x, 500, cw, 62)
        G_Icone(g, d[1], x + 14, 513, 14, Paleta.mut)
        G_Texto(g, d[2], x + 34, 511, cw - 40, 16, 11, Paleta.mut)
        G_Texto(g, d[3], x + 14, 530, cw - 24, 26, 19, Paleta.txt, "semi")
    }
    ; linha de status
    txt := UI.status
    p := InStr(txt, "`n")
    if (p)
        txt := SubStr(txt, 1, p - 1)
    ruim := RegExMatch(txt, "i)^(nao |não |parei|aviso|o roblox fechou|vigia)")
    UI_Card(g, 212, 572, 664, 40, Paleta.statusBg)
    G_Bola(g, ruim ? Paleta.aviso : (Rodando ? Paleta.ok : Paleta.ok), 232, 592, 4.5)
    G_Texto(g, txt, 246, 572, 616, 40, 12, Paleta.txt, "normal", 0, true, false, true)
}

; ---------------- abas ----------------
UI_AbaVara(g) {
    global Paleta, Vara, CtlTecla, CtlSlotVara, CtlSlotTroca, UI
    UI_Titulo(g, "Vara e hotbar", "Qual vara o macro joga e onde ela fica na sua hotbar.")
    desc := (Vara = "Black Fairy") ? "Skin padrão e a câmera de sempre (o cutelo aparece no meio)"
        : (Vara = "Normal") ? "Qualquer vara com a barra branca padrão do Fisch" : "Use a skin padrão da vara"
    UI_Linha(g, 140, 62, "fishing-rod", "Vara", desc)
    UI_Select(g, 876 - 16 - 250, 153, 250, 36, UI_IconeVara(Vara), UI_NomeVara(Vara), "Vara")
    ; tecla especial
    if (Vara = "Normal")
        UI_Linha(g, 210, 62, "keyboard", "Tecla especial", "A vara normal não usa tecla especial")
    else
        UI_Linha(g, 210, 62, "keyboard", "Tecla especial", "A mesma que você usa no Fisch")
    UI_Tecla(g, 876 - 16, 225)
    UI_Linha(g, 280, 62, "hash", "Slot da vara", "Número da vara na hotbar")
    UI_Select(g, 876 - 16 - 96, 293, 96, 36, "", "Slot " CtlSlotVara, "SlotVara")
    UI_Linha(g, 350, 62, "repeat", "Slot de troca", "Outro item qualquer da hotbar")
    UI_Select(g, 876 - 16 - 96, 363, 96, 36, "", "Slot " CtlSlotTroca, "SlotTroca")
    UI_LinhaToggle(g, 420, 62, "scan-eye", "Conferir a vara na mão", "Olha a hotbar antes de cada lançamento", "Conferir")
}

; A tecla atual + o botao Trocar (encostados na direita em xDir).
UI_Tecla(g, xDir, y) {
    global Paleta, UI, CtlTecla
    rot := NomeCurtoTecla(TeclaDoNome(CtlTecla))
    kw := Max(46, G_Largura(g, rot, 12.5, "semi") + 26)
    if (UI.esperando) {
        bw := 150
        x := xDir - bw - 10 - kw
        UI_Teclinha(g, x, y, kw, 30, rot)
        UI_Area("tecla", x + kw + 10, y, bw, 30)
        G_RR(g, Paleta.accFraco, x + kw + 10, y, bw, 30, 7)
        G_Borda(g, Paleta.acc, x + kw + 10, y, bw, 30, 7)
        G_Texto(g, "Aperta a tecla... (Esc)", x + kw + 10, y, bw, 30, 11.5, UI_CorIconeAcesa(), "semi", 1)
    } else {
        x := xDir - 76 - 10 - kw
        UI_Teclinha(g, x, y, kw, 30, rot)
        UI_Botao(g, x + kw + 10, y, 76, 30, "Trocar", "", "tecla", "sec", 12)
    }
}

UI_AbaMinigame(g) {
    UI_Titulo(g, "Minigame", "O que o macro faz enquanto o peixe tá no minigame.")
    UI_LinhaToggle(g, 140, 52, "shield", "Parry (Oppressor)", "Aperta a tecla especial quando a caixa acende", "Parry")
    UI_LinhaToggle(g, 198, 52, "rotate-ccw", "2º parry (Oppressor)", "Rebate a bola que volta quicando", "Parry2")
    UI_LinhaToggle(g, 256, 52, "sparkles", "Soul Judgement (Black Fairy)", "Acerta o cutelo quando a faixa chega na estrela", "SJ")
    UI_LinhaToggle(g, 314, 52, "crosshair", "Marcadores na tela", "Risquinhos coloridos do que o macro tá vendo (F4)", "Marcas")
    UI_LinhaToggle(g, 372, 52, "file-text", "Gravar log e diário", "FischMacro_log5.csv e FischMacro_diario.txt (pro Claude analisar)", "Log")
    UI_LinhaToggle(g, 430, 52, "camera", "Fotos do 2º parry / Soul Judgement", "Só liga se o Claude pedir (ocupam espaço)", "Fotos")
}

UI_AbaExtras(g) {
    global Paleta, CtlResumo, CtlTimer
    UI_Titulo(g, "Extras", "Avisos no Discord, timer e o vigia anti-trava.")
    UI_Linha(g, 140, 100, "message-circle", "Discord", "Link do webhook do canal (fica salvo só no seu PC)")
    ; o campo do link (a caixa de texto de verdade fica por cima, no UI_AjustarDiscord)
    G_RR(g, Paleta.segBg, 228, 190, 516, 36, UI_Raio())
    G_Borda(g, Paleta.chipBd, 228, 190, 516, 36, UI_Raio())
    UI_Botao(g, 756, 190, 104, 36, "Testar", "", "btn:PainelTestarDiscord", "sec", 12.5)
    UI_LinhaToggle(g, 248, 54, "bell", "Avisos no Discord", "Quando liga/para, trava ou o Roblox fecha", "Avisos")
    UI_Linha(g, 308, 54, "clipboard-list", "Resumo no Discord", "Manda as estatísticas da sessão de tempos em tempos")
    UI_Select(g, 876 - 16 - 140, 317, 140, 36, "", CtlResumo, "Resumo")
    UI_Linha(g, 368, 54, "timer", "Parar sozinho depois de", "Timer: para o macro (espera o peixe da vez acabar)")
    UI_Select(g, 876 - 16 - 140, 377, 140, 36, "", CtlTimer, "Timer")
    UI_LinhaToggle(g, 428, 54, "shield-check", "Vigia anti-trava", "3 sem peixe: puxa a vara  •  6: avisa  •  20: para o macro", "Vigia")
}

UI_AbaTotens(g) {
    global Paleta, CtlSlotSundial, CtlSlotAurora, CtlSundial, CtlAurora
    UI_Titulo(g, "Totens", "Sempre de noite com o Sundial e uma Aurora a cada noite.")
    xt := 876 - 16 - UI_LarguraToggle()
    UI_Linha(g, 140, 62, "sun", "Sundial", "Se for dia, usa o Sundial (vira noite)")
    UI_Select(g, xt - 12 - 96, 153, 96, 36, "", "Slot " CtlSlotSundial, "SlotSundial")
    UI_Area("tgl:Sundial", xt - 4, 140, UI_LarguraToggle() + 20, 62)
    UI_Toggle(g, xt, 140 + (62 - UI_AlturaToggle()) / 2, CtlSundial)
    UI_Linha(g, 210, 62, "rainbow", "Aurora", "De noite, sem aurora no céu, usa uma Aurora")
    UI_Select(g, xt - 12 - 96, 223, 96, 36, "", "Slot " CtlSlotAurora, "SlotAurora")
    UI_Area("tgl:Aurora", xt - 4, 210, UI_LarguraToggle() + 20, 62)
    UI_Toggle(g, xt, 210 + (62 - UI_AlturaToggle()) / 2, CtlAurora)
    UI_Linha(g, 280, 62, "scan-search", "Testar leitura do canto", "Lê agora o sol/lua e a aurora no canto de baixo à direita")
    UI_Botao(g, 876 - 16 - 104, 293, 104, 36, "Testar", "", "btn:PainelTestarHUD", "sec", 12.5)
    UI_Card(g, 212, 350, 664, 72)
    G_Icone(g, "lightbulb", 230, 366, 16, Paleta.tileIc)
    G_Texto(g, "Só usa totem se ler 2x a mesma coisa. Slot vazio = acabou (avisa no Discord)."
        . "`nRainbow, Shiny e Mutation: em breve.", 256, 362, 600, 44, 11.5, Paleta.mut, "normal", 0, false, true)
}

UI_AbaAparencia(g) {
    global Paleta, Paletas, Tema
    UI_Titulo(g, "Aparência", "Escolhe o visual do macro (muda na hora).")
    cw := (664 - 2 * 12) / 3
    temas := [["fluent", "Fluent", "Estilo Windows 11"], ["oceano", "Oceano", "Vidro fosco e ondas"], ["neon", "Neon", "Escuro com brilho"]]
    for i, tt in temas {
        x := 212 + (i - 1) * (cw + 12), y := 140, k := tt[1], th := Paletas[k], sel := (k = Tema), id := "tema:" k
        UI_Area(id, x, y, cw, 196)
        UI_Card(g, x, y, cw, 196)
        ; miniatura do tema
        mx := x + 12, my := y + 12, mw := cw - 24
        G_RRDegrade(g, th.bg1, th.bg2, mx, my, mw, 120, 8, true)
        G_RR(g, (0xE6 << 24) | (th.txt & 0xFFFFFF), mx + 10, my + 12, 38, 8, 4)
        Loop, 3
        {
            j := A_Index - 1
            if (j = 0)
                G_RRDegrade(g, th.acc, th.acc2, mx + 10, my + 32, 34, 9, 4)
            else
                G_RR(g, (0x80 << 24) | (th.navMut & 0xFFFFFF), mx + 10, my + 32 + j * 14, 34, 9, 4)
            G_RR(g, (th.card >> 24 = 0xFF) ? th.card : th.card | 0x0E000000, mx + 56, my + 32 + j * 28, mw - 66, 22, 5)
            G_RRDegrade(g, th.acc, th.acc2, mx + mw - 34, my + 39 + j * 28, 20, 9, 4.5)
        }
        G_Texto(g, tt[2], x + 14, y + 140, cw - 60, 22, 14, Paleta.txt, "semi")
        G_Texto(g, tt[3], x + 14, y + 162, cw - 60, 18, 11, Paleta.mut)
        if (sel) {
            G_Borda(g, Paleta.acc, x, y, cw, 196, Paleta.raio, 2)
            G_Bola(g, Paleta.acc, x + cw - 22, y + 154, 9)
            G_Icone(g, "check", x + cw - 29, y + 147, 14, Paleta.onAcc)
        } else {
            if (UI_Em(id))
                G_Borda(g, Paleta.accMeio, x, y, cw, 196, Paleta.raio, 1.5)
            G_Circulo(g, Paleta.chipBd, x + cw - 22, y + 154, 9, 1.5)
        }
    }
    UI_LinhaToggle(g, 348, 62, "sparkles", "Destaque ao passar o mouse", "Os botões acendem quando o mouse passa em cima", "Hover")
}

UI_AbaAjuda(g) {
    global Paleta, VersaoMacro, TeclaLigar, TeclaRecarregar, TeclaFechar, TeclaMarcas, TeclaPainel
    UI_Titulo(g, "Ajuda", "Teclas e dicas.")
    UI_Card(g, 212, 140, 664, 160)
    G_Texto(g, "TECLAS  (funcionam com o jogo na frente)", 230, 150, 500, 18, 10.5, Paleta.mut, "semi")
    teclas := [[TeclaLigar, "começa / para  (o painelzinho do canto continua)"], [TeclaRecarregar, "recarrega o macro  (zera as estatísticas)"]
        , [TeclaFechar, "fecha o macro"], [TeclaMarcas, "mostra / esconde os marcadores"], [TeclaPainel, "para e volta pra este painel"]]
    for i, t in teclas {
        y := 174 + (i - 1) * 24
        UI_Teclinha(g, 230, y, 44, 20, NomeDaTecla(t[1]), 11)
        G_Texto(g, t[2], 288, y - 1, 560, 22, 12, Paleta.txt)
    }
    UI_LinhaToggle(g, 308, 52, "refresh-cw", "Procurar versão nova ao abrir", "Confere no GitHub do Alex se saiu atualização", "ProcurarUpdate")
    UI_Linha(g, 366, 52, "download", "Versão instalada: v" VersaoMacro, "Se tiver uma nova, aparece o botão verde lá em cima")
    UI_Botao(g, 876 - 16 - 140, 374, 140, 36, "Procurar agora", "", "btn:PainelProcurarAgora", "sec", 12.5)
    UI_Card(g, 212, 424, 664, 64)
    G_Texto(g, "•  Suas escolhas ficam no FischMacro.ini (não compartilhe: tem o link do Discord)."
        . "`n•  Roblox em tela cheia (F11). Se nem um autoclicker clicar no jogo, reinicia o PC."
        . "`n•  Fechar esta janela fecha o macro.", 230, 432, 630, 50, 11, Paleta.mut, "normal", 0, false, true)
}

UI_NomeVara(v) {
    return (v = "Normal") ? "Vara normal" : v
}

UI_IconeVara(v) {
    return (v = "Oppressor") ? "swords" : (v = "Black Fairy") ? "sparkles" : "fishing-rod"
}

; ---------------- listas que abrem ----------------
; O que tem em cada lista: [valor, rotulo, icone, explicacao, desativado]
UI_ItensDaLista(nome) {
    if (nome = "Vara")
        return [["Oppressor", "Oppressor", "swords", "Parry da caixa e 2º parry", 0]
            , ["Black Fairy", "Black Fairy", "sparkles", "Barra da guitarra e Soul Judgement", 0]
            , ["Normal", "Vara normal", "fishing-rod", "Qualquer vara com a barra branca", 0]
            , ["", "Verdant Oath", "sprout", "Em breve", 1]]
    if (nome = "Resumo")
        return [["Nunca", "Nunca"], ["10 min", "10 min"], ["30 min", "30 min"], ["1 hora", "1 hora"]]
    if (nome = "Timer")
        return [["Nunca", "Nunca"], ["30 min", "30 min"], ["1 hora", "1 hora"], ["2 horas", "2 horas"]
            , ["3 horas", "3 horas"], ["5 horas", "5 horas"], ["8 horas", "8 horas"]]
    lista := []                                     ; slots: 1 a 9
    Loop, 9
        lista.Push([A_Index "", A_Index ""])
    return lista
}

UI_Lista(g) {
    global UI, Paleta
    nome := UI.menu, anc := UI.ancora[nome]
    if (!IsObject(anc)) {
        UI.menu := ""
        return
    }
    itens := UI_ItensDaLista(nome), atual := UI_LerCtl(nome)
    if (nome = "Vara") {                            ; lista grande com icone e explicacao
        w := 300, ih := 54, h := 16 + ih * itens.Length()
        x := anc[1] + anc[3] - w, y := anc[2] + anc[4] + 6
    } else if (InStr(nome, "Slot") = 1) {           ; grade 3x3 de numeros
        w := 3 * 40 + 2 * 6 + 16, h := 3 * 36 + 2 * 6 + 16
        x := anc[1] + anc[3] - w, y := anc[2] + anc[4] + 6
    } else {                                        ; lista simples
        w := Max(anc[3], 150), ih := 34, h := 12 + ih * itens.Length()
        x := anc[1] + anc[3] - w, y := anc[2] + anc[4] + 6
    }
    if (y + h > UI.h - 8)                           ; nao cabe embaixo: abre pra cima
        y := anc[2] - 6 - h
    UI_Area("lista", x, y, w, h)
    G_Aura(g, 0x70000000, x, y, w, h, 12, 8, 6)
    G_RR(g, Paleta.menuBg, x, y, w, h, 12)
    G_Borda(g, Paleta.menuBd, x, y, w, h, 12)
    if (nome = "Vara") {
        yy := y + 8
        for i, it in itens {
            id := it[5] ? "lista" : "opt:" nome ":" it[1]
            sel := (it[1] = atual && !it[5])
            UI_Area(id, x + 6, yy, w - 12, ih)
            if (sel)
                G_RR(g, Paleta.accFraco, x + 6, yy, w - 12, ih, 8)
            else if (UI_Em(id) && !it[5])
                G_RR(g, Paleta.hover, x + 6, yy, w - 12, ih, 8)
            G_RR(g, it[5] ? 0x0AFFFFFF : Paleta.tile, x + 14, yy + 9, 36, 36, 8)
            G_Icone(g, it[3], x + 23, yy + 18, 18, it[5] ? Paleta.dim : Paleta.tileIc)
            G_Texto(g, it[2], x + 62, yy + 8, w - 120, 20, 13, it[5] ? Paleta.dim : Paleta.txt, "semi")
            G_Texto(g, it[4], x + 62, yy + 28, w - 120, 17, 11, it[5] ? Paleta.dim : Paleta.mut)
            if (sel)
                G_Icone(g, "check", x + w - 34, yy + 18, 18, UI_CorIconeAcesa())
            if (it[5]) {
                G_RR(g, 0x12FFFFFF, x + w - 84, yy + 17, 64, 20, 10)
                G_Texto(g, "em breve", x + w - 84, yy + 17, 64, 20, 10, Paleta.dim, "semi", 1)
            }
            yy += ih
        }
    } else if (InStr(nome, "Slot") = 1) {
        for i, it in itens {
            cx := x + 8 + Mod(i - 1, 3) * 46, cy := y + 8 + ((i - 1) // 3) * 42
            id := "opt:" nome ":" it[1], sel := (it[1] = atual)
            UI_Area(id, cx, cy, 40, 36)
            if (sel)
                UI_Destaque(g, cx, cy, 40, 36, 8)
            else {
                G_RR(g, UI_Em(id) ? Paleta.accFraco : Paleta.chip, cx, cy, 40, 36, 8)
                G_Borda(g, Paleta.chipBd, cx, cy, 40, 36, 8)
            }
            G_Texto(g, it[2], cx, cy, 40, 36, 13, sel ? Paleta.onAcc : Paleta.chipTxt, "semi", 1)
        }
    } else {
        yy := y + 6
        for i, it in itens {
            id := "opt:" nome ":" it[1], sel := (it[1] = atual)
            UI_Area(id, x + 6, yy, w - 12, ih)
            if (sel)
                G_RR(g, Paleta.accFraco, x + 6, yy, w - 12, ih, 7)
            else if (UI_Em(id))
                G_RR(g, Paleta.hover, x + 6, yy, w - 12, ih, 7)
            G_Texto(g, it[2], x + 18, yy, w - 60, ih, 12.5, sel ? Paleta.txt : Paleta.chipTxt, sel ? "semi" : "normal")
            if (sel)
                G_Icone(g, "check", x + w - 34, yy + (ih - 16) / 2, 16, UI_CorIconeAcesa())
            yy += ih
        }
    }
}

; ---------------- caixa do Discord ----------------
; So aparece na aba Extras. A cor de fundo dela e copiada do desenho (assim combina com o tema).
UI_AjustarDiscord() {
    global UI, AbaAtual
    static ultCor := ""
    if (AbaAtual != "Extras") {
        GuiControl, Painel:Hide, CtlDiscordURL
        return
    }
    cor := 0
    DllCall("gdiplus\GdipBitmapGetPixel", "UPtr", UI.bmp, "Int", 236, "Int", 196, "UInt*", cor)
    hex := UI_Hex(cor)
    if (hex != ultCor) {
        ultCor := hex
        Gui, Painel:Color, , %hex%
        GuiControl, Painel:MoveDraw, CtlDiscordURL
    }
    GuiControl, Painel:Show, CtlDiscordURL
    DllCall("SetWindowPos", "Ptr", UI.edit, "Ptr", 0, "Int", 0, "Int", 0, "Int", 0, "Int", 0, "UInt", 0x13)
    DllCall("InvalidateRect", "Ptr", UI.edit, "Ptr", 0, "Int", 1)
}

; ---------------- mouse ----------------
UI_DaJanela(hwnd) {
    global PainelHwnd, UI
    return (hwnd = PainelHwnd || hwnd = UI.pic)
}

UI_WM_LBUTTONDOWN(wParam, lParam, msg, hwnd) {
    global PainelHwnd
    if (!UI_DaJanela(hwnd))
        return
    x := lParam & 0xFFFF, y := (lParam >> 16) & 0xFFFF
    id := UI_AcharArea(x, y)
    if (id = "arrastar") {                          ; segura no cabecalho: arrasta a janela
        PostMessage, 0xA1, 2, , , ahk_id %PainelHwnd%
        return
    }
    UI_Clique(id)
}

UI_WM_MOUSEMOVE(wParam, lParam, msg, hwnd) {
    global UI, PainelHwnd, UsarHover
    static rastreando := false
    if (!UI_DaJanela(hwnd) || !UsarHover)
        return
    x := lParam & 0xFFFF, y := (lParam >> 16) & 0xFFFF
    id := UI_AcharArea(x, y)
    if (id = "arrastar" || id = "lista")
        id := ""
    if (id != UI.hover) {
        UI.hover := id
        UI_PedirDesenho()
    }
    ; pede pro Windows avisar quando o mouse sair da janela (pra apagar o destaque)
    VarSetCapacity(tme, 8 + 2 * A_PtrSize, 0)
    NumPut(8 + 2 * A_PtrSize, tme, 0, "UInt"), NumPut(2, tme, 4, "UInt"), NumPut(PainelHwnd, tme, 8, "Ptr")
    DllCall("TrackMouseEvent", "Ptr", &tme)
}

UI_WM_MOUSELEAVE(wParam, lParam, msg, hwnd) {
    global UI
    if (!UI_DaJanela(hwnd))
        return
    if (UI.hover != "") {
        UI.hover := ""
        UI_PedirDesenho()
    }
}

; Maozinha em cima do que da pra clicar.
UI_WM_SETCURSOR(wParam, lParam, msg, hwnd) {
    global UI
    if (!UI_DaJanela(wParam) || UI.hover = "")
        return
    DllCall("SetCursor", "Ptr", DllCall("LoadCursor", "Ptr", 0, "Ptr", 32649, "Ptr"))
    return true
}

; Decide o que fazer com o clique.
UI_Clique(id) {
    global
    local tipo, resto, p, nome, valor, abriuEsta
    if (UI.esperando && id != "tecla") {            ; tava esperando uma tecla: clicou fora, cancela
        UI_PararTecla()
    }
    if (UI.menu != "") {                            ; tem lista aberta
        if (SubStr(id, 1, 4) = "opt:") {
            resto := SubStr(id, 5), p := InStr(resto, ":")
            nome := SubStr(resto, 1, p - 1), valor := SubStr(resto, p + 1)
            UI.menu := ""
            UI_Escolher(nome, valor)
            return
        }
        if (id = "lista")
            return                                  ; clicou no fundo da lista: nada
        abriuEsta := (id = "sel:" UI.menu)
        UI.menu := ""
        UI_Desenhar()
        if (abriuEsta || SubStr(id, 1, 4) = "sel:" || id = "")
            return                                  ; clicar fora so fecha a lista
    }
    if (id = "")
        return
    p := InStr(id, ":")
    tipo := p ? SubStr(id, 1, p - 1) : id, resto := p ? SubStr(id, p + 1) : ""
    if (tipo = "nav") {
        AbaAtual := resto
        UI_Desenhar()
    } else if (tipo = "tgl") {
        UI_SetarCtl(resto, !UI_LerCtl(resto))
        Gosub, PainelOpcao
        UI_Desenhar()
    } else if (tipo = "sel") {
        UI.menu := resto
        UI_Desenhar()
    } else if (tipo = "tema") {
        UI_TrocarTema(resto)
    } else if (tipo = "tecla") {
        if (UI.esperando)
            UI_PararTecla()
        else
            UI_ComecarTecla()
    } else if (tipo = "btn") {
        UI_AcaoLabel := resto                       ; roda "por fora" (pode demorar ou abrir pergunta)
        SetTimer, UI_RodarAcao, -1
    } else if (tipo = "min") {
        WinMinimize, ahk_id %PainelHwnd%
    } else if (tipo = "fechar") {
        ExitApp
    }
}

UI_RodarAcao:
    if (IsLabel(UI_AcaoLabel))
        Gosub, %UI_AcaoLabel%
return

; Escolheu um item de uma lista.
UI_Escolher(nome, valor) {
    UI_SetarCtl(nome, valor)
    if (nome = "Vara")
        Gosub, PainelVara
    else
        Gosub, PainelOpcao
    UI_Desenhar()
}

; Le/escreve as variaveis CtlXxx (o que o painel mostra) pelo nome.
UI_LerCtl(nome) {
    global
    return Ctl%nome%
}

UI_SetarCtl(nome, valor) {
    global
    Ctl%nome% := valor
}

; ---------------- trocar a tecla especial (clica e aperta) ----------------
; Teclado: um "InputHook" espera a proxima tecla (pega ate aperto bem rapidinho).
; Mouse (clique direito, do meio, laterais): o macro olha os botoes de 30 em 30ms.
UI_ComecarTecla() {
    global UI, UI_Hook
    UI.esperando := true, UI.espT := A_TickCount
    UI_Hook := InputHook("T10")                     ; desiste sozinho em 10s
    UI_Hook.KeyOpt("{All}", "E")                    ; qualquer tecla termina a espera...
    UI_Hook.KeyOpt("{F1}{F2}{F3}{F4}{F5}{LWin}{RWin}", "-E")   ; ...menos as do macro
    UI_Hook.Start()
    UI_Desenhar()
    SetTimer, UI_OlharTecla, 30
}

UI_PararTecla() {
    global UI, UI_Hook
    SetTimer, UI_OlharTecla, Off
    if (IsObject(UI_Hook) && UI_Hook.InProgress)
        UI_Hook.Stop()
    UI.esperando := false
    UI_Desenhar()
}

UI_OlharTecla:
    teclaNova := ""
    for iTec, kTec in ["RButton", "MButton", "XButton1", "XButton2"] {   ; botoes do mouse
        if (GetKeyState(kTec, "P")) {
            teclaNova := kTec
            break
        }
    }
    if (teclaNova = "" && UI_Hook.InProgress)
        return                                      ; ainda esperando
    if (teclaNova = "" && UI_Hook.EndReason = "EndKey" && UI_Hook.EndKey != "Escape")
        teclaNova := UI_TeclaNormal(UI_Hook.EndKey)
    UI_PararTecla()                                 ; Esc, tempo esgotado ou pegou a tecla
    if (teclaNova != "") {
        CtlTecla := NomeDaTecla(teclaNova)
        Gosub, PainelTecla
        UI_Desenhar()
    }
return

; "LShift" -> "Shift", "LControl" -> "Ctrl", "A" -> "a"...
UI_TeclaNormal(k) {
    if k in LShift,RShift
        return "Shift"
    if k in LControl,RControl,Control
        return "Ctrl"
    if k in LAlt,RAlt
        return "Alt"
    if (StrLen(k) = 1)
        StringLower, k, k
    return k
}

; ============================================================
;  PAINELZINHO DO CANTO (PASSO 13, desenhado no 16)
; ============================================================
; Uma caixinha de cantos redondos no canto da tela (bem acima da faixa que o macro fotografa),
; nas cores do tema. Nao pega clique (o clique passa pro jogo) e nao rouba o foco do Roblox.
MiniCriar() {
    global
    local bi, bits
    G_Iniciar()
    Gui, Mini:New, +AlwaysOnTop -Caption +ToolWindow +E0x80020 -DPIScale +HwndMiniHwnd
    MiniW := 440, MiniH := 172, MiniVisivel := false, MiniChave := ""
    VarSetCapacity(bi, 40, 0)                       ; imagem 32 bits (com transparencia) pra desenhar
    NumPut(40, bi, 0, "UInt"), NumPut(MiniW, bi, 4, "Int"), NumPut(-MiniH, bi, 8, "Int")
    NumPut(1, bi, 12, "UShort"), NumPut(32, bi, 14, "UShort")
    bits := 0
    MiniHbm := DllCall("CreateDIBSection", "Ptr", 0, "Ptr", &bi, "UInt", 0, "Ptr*", bits, "Ptr", 0, "UInt", 0, "Ptr")
    MiniDC := DllCall("CreateCompatibleDC", "Ptr", 0, "Ptr")
    DllCall("SelectObject", "Ptr", MiniDC, "Ptr", MiniHbm, "Ptr")
    MiniG := 0
    DllCall("gdiplus\GdipCreateFromHDC", "Ptr", MiniDC, "UPtr*", MiniG)
    G_Qualidade(MiniG)
}

; Atualiza o painelzinho (so redesenha se mudou) e mostra ele se tiver escondido.
MiniAtualizar(texto) {
    global Rodando, Pausado, Vara, TeclaLigar, TeclaRecarregar, TeclaFechar, TeclaMarcas, TeclaPainel
    global MiniHwnd, MiniVisivel, MiniChave, MiniG, MiniW, MiniH, TelaAviso, Paleta, Tema
    estado := !Rodando ? "PARADO" : (Pausado ? "PAUSADO" : "RODANDO")
    p := InStr(texto, "`n")
    etapa := p ? SubStr(texto, 1, p - 1) : texto
    detalhe := p ? SubStr(texto, p + 1) : ""
    b := "  " Chr(0x2022) "  "
    if (Rodando && TelaAviso != "")
        fim := TelaAviso, corFim := Paleta.aviso
    else
        fim := TeclaLigar (Rodando ? " para" : " começa") b TeclaRecarregar " recarrega" b TeclaFechar " fecha" b TeclaMarcas " marcadores" b TeclaPainel " painel", corFim := Paleta.dim
    sessao := TextoSessaoCurta()
    chave := estado "|" Vara "|" sessao "|" etapa "|" detalhe "|" fim "|" Tema
    if (chave == MiniChave && MiniVisivel)
        return
    MiniChave := chave
    g := MiniG
    cor := (estado = "RODANDO") ? Paleta.ok : (estado = "PAUSADO") ? Paleta.aviso : Paleta.parado
    DllCall("gdiplus\GdipGraphicsClear", "UPtr", g, "UInt", 0)
    G_RR(g, Paleta.miniBg, 0, 0, MiniW, MiniH, 16)
    if (Paleta.deco = "oceano")
        G_RRDegrade(g, 0x1A2FD3E0, 0x002FD3E0, 0, 0, MiniW, MiniH, 16, true)
    else if (Paleta.deco = "neon")
        G_RRDegrade(g, 0x22A855F7, 0x00EC4899, 0, 0, MiniW, MiniH, 16)
    G_Borda(g, (Paleta.deco = "fluent") ? 0xFF363636 : Paleta.menuBd, 0, 0, MiniW, MiniH, 16)
    G_RR(g, cor, 0, 14, 5, MiniH - 28, 2.5)                ; faixa colorida do estado
    G_Bola(g, cor, 22, 21, 4.5)
    G_Texto(g, estado, 32, 9, 150, 24, 13, cor, "semi")
    G_Texto(g, UI_NomeVara(Vara) b "FischMacro", 170, 10, 254, 22, 11.5, Paleta.mut, "normal", 2)
    G_Texto(g, sessao, 18, 33, 406, 24, 13, Paleta.txt, "semi", 0, true, false, true)
    G_Linha(g, (Paleta.deco = "fluent") ? 0xFF363636 : Paleta.menuBd, 18, 61.5, 424, 61.5)
    G_Texto(g, etapa, 18, 67, 406, 34, 12, Paleta.txt, "normal", 0, false, true, true)
    G_Texto(g, detalhe, 18, 102, 406, 44, 10, Paleta.mut, "mono", 0, false, true, true)
    G_Texto(g, fim, 18, 148, 406, 18, 10.5, corFim, "normal", 0, true, false, true)
    if (!MiniVisivel) {
        MiniVisivel := true
        Gui, Mini:Show, % "NoActivate x10 y" (A_ScreenHeight - 400) " w" MiniW " h" MiniH
    }
    MiniJogarNaTela()
}

MiniJogarNaTela() {
    global MiniHwnd, MiniDC, MiniW, MiniH
    VarSetCapacity(pt, 8, 0), NumPut(10, pt, 0, "Int"), NumPut(A_ScreenHeight - 400, pt, 4, "Int")
    VarSetCapacity(sz, 8, 0), NumPut(MiniW, sz, 0, "Int"), NumPut(MiniH, sz, 4, "Int")
    VarSetCapacity(org, 8, 0)
    blend := (1 << 24) | (235 << 16)                 ; usa a transparencia do desenho, com 92% de opacidade
    DllCall("UpdateLayeredWindow", "Ptr", MiniHwnd, "Ptr", 0, "Ptr", &pt, "Ptr", &sz, "Ptr", MiniDC, "Ptr", &org
        , "UInt", 0, "UInt*", blend, "UInt", 2)
}

; Redesenha da proxima vez mesmo sem mudar nada (trocou o tema).
MiniForcar() {
    global MiniChave
    MiniChave := ""
}

MiniEsconder() {
    global MiniVisivel
    if (MiniVisivel) {
        MiniVisivel := false
        Gui, Mini:Hide
    }
}

; ---- gerado por tools/ui2/gen_ui16.py (cores dos temas e icones) - nao editar na mao ----
UI_Paletas() {
    p := {}
    p["fluent"] := {bg1: 0xFF1F1F1F, bg2: 0xFF1A1A1A, deco: "fluent", navSel: 0xFF2D2D2D, navTxt: 0xFFFFFFFF
        , navMut: 0xFFA8A8A8, card: 0xFF2A2A2A, cardBd: 0xFF363636, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0xFF333333, tileIc: 0xFF4CC2FF, txt: 0xFFFFFFFF, mut: 0xFFA8A8A8, dim: 0xFF7A7A7A
        , acc: 0xFF4CC2FF, acc2: 0xFF4CC2FF, onAcc: 0xFF002A40, accFraco: 0x244CC2FF, accMeio: 0x8C4CC2FF
        , chip: 0xFF333333, chipBd: 0xFF3D3D3D, chipTxt: 0xFFE8E8E8, segBg: 0xFF202020, brilho: 0, raio: 8
        , toggleWin: 1, btnTxt: 0xFF002A40, logo1: 0xFF4CC2FF, logo2: 0xFF4CC2FF, logoIc: 0xFF002A40
        , statusBg: 0xFF232323, mono: 0xFFD6D6D6, menuBg: 0xFF2B2B2B, menuBd: 0xFF3A3A3A, miniBg: 0xFF202020
        , hover: 0x0DFFFFFF, tint: 0x0F4CC2FF, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["oceano"] := {bg1: 0xFF041321, bg2: 0xFF073247, deco: "oceano", navSel: 0x17FFFFFF, navTxt: 0xFFFFFFFF
        , navMut: 0xFF8FB3C4, card: 0x0EFFFFFF, cardBd: 0x21FFFFFF, cardHi: 0x1AFFFFFF, vidro: 1
        , tile: 0x243EE6D0, tileIc: 0xFF5EF2DF, txt: 0xFFF2FBFF, mut: 0xFF8FB3C4, dim: 0xFF5F8496
        , acc: 0xFF2FD3E0, acc2: 0xFF2F8CFF, onAcc: 0xFF03202B, accFraco: 0x242FD3E0, accMeio: 0x8C2FD3E0
        , chip: 0x12FFFFFF, chipBd: 0x1AFFFFFF, chipTxt: 0xFFD7EEF7, segBg: 0x38000000, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF03202B, logo1: 0xFF2FD3E0, logo2: 0xFF2F8CFF, logoIc: 0xFF03202B
        , statusBg: 0x40000000, mono: 0xFFBFE6F2, menuBg: 0xFF0B2A3C, menuBd: 0x29FFFFFF, miniBg: 0xFF062235
        , hover: 0x0FFFFFFF, tint: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["neon"] := {bg1: 0xFF0D0B13, bg2: 0xFF0A090F, deco: "neon", navSel: 0x24A855F7, navTxt: 0xFFFFFFFF
        , navMut: 0xFF8E86A3, card: 0xFF15121D, cardBd: 0xFF2A2338, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29A855F7, tileIc: 0xFFC084FC, txt: 0xFFF5F3FF, mut: 0xFF8E86A3, dim: 0xFF625B75
        , acc: 0xFFA855F7, acc2: 0xFFEC4899, onAcc: 0xFFFFFFFF, accFraco: 0x24A855F7, accMeio: 0x8CA855F7
        , chip: 0xFF1E1A29, chipBd: 0xFF2C2540, chipTxt: 0xFFD9D4E8, segBg: 0xFF0F0D16, brilho: 1, raio: 10
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFFA855F7, logo2: 0xFFEC4899, logoIc: 0xFFFFFFFF
        , statusBg: 0xFF100E17, mono: 0xFFD9D4E8, menuBg: 0xFF17131F, menuBd: 0xFF2E2640, miniBg: 0xFF100E17
        , hover: 0x12C084FC, tint: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    return p
}

UI_IconeIndice() {
    static m := ""
    if (!IsObject(m)) {
        m := {}
        m["fishing-rod"] := 0
        m["swords"] := 1
        m["zap"] := 2
        m["moon-star"] := 3
        m["palette"] := 4
        m["info"] := 5
        m["play"] := 6
        m["square"] := 7
        m["minus"] := 8
        m["x"] := 9
        m["download"] := 10
        m["keyboard"] := 11
        m["hash"] := 12
        m["repeat"] := 13
        m["scan-eye"] := 14
        m["shield"] := 15
        m["rotate-ccw"] := 16
        m["sparkles"] := 17
        m["crosshair"] := 18
        m["file-text"] := 19
        m["camera"] := 20
        m["message-circle"] := 21
        m["bell"] := 22
        m["clipboard-list"] := 23
        m["timer"] := 24
        m["shield-check"] := 25
        m["sun"] := 26
        m["rainbow"] := 27
        m["scan-search"] := 28
        m["refresh-cw"] := 29
        m["lightbulb"] := 30
        m["clock"] := 31
        m["fish"] := 32
        m["gauge"] := 33
        m["mouse-pointer-click"] := 34
        m["chevron-down"] := 35
        m["chevron-up"] := 36
        m["check"] := 37
        m["sprout"] := 38
    }
    return m
}

; folha de icones (PNG branco com transparencia) de cada tamanho, em base64
UI_FolhaB64(tam) {
    s := ""
    if (tam = 14) {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAr4AAAASCAYAAAC9xt3JAAAbD0lEQVR4Xu2dCfg1VV3Hz0nNJdxTU7FUkiSXzEwzFxTMLLdS0cytRzHNzAUTFXdzQ0LEXcwFXHKBLAGlENfUEAgMUrASxNzIBQXJBfn2fIbvuZ07d86cM/974cWX+T3PPO99/3dm7pxzfsv3t50JYaaZZppppplmmmmmmWaaaaaZZppppplmmmmm7YNifxiS7hlCuH4I4dshhONjjGdc0oYq6RdDCHcLIRwRYzxrWzyfpMuGEG4fQtg5hG4e/zOE8OkY4w+nPI+knwkh3Nb3UQjhCyGE42KMF0y5z0wzJZL06yGEc2KM8OQ2IUm/ww/HGI/eJg/QI0m7hxAUY/xwNk/3CCF8PMZ4Xu0ZMzm9C/cJIXx0ipxKunEIgWfIde7VQghXDiHsG2M8t/YMFwVleuxXPC70D3rs/Km/5zHe2dd9LMZ4+hbucYMQwu+GENCLEHrwyBjj17Zwr98OIdzc150SY/zU1HtkvLIRfpa0i+Xi81t9lu2VNsQ/2509lfRzIYQdY4ynba9rv01J0q0k/VDSRyT9h6QLJH1G0h9OeTBJb5R0vKSjk6DnJOlX/R3nvHHivXeR9DVJX5L0z1OuhTDIkt4m6ThJ9+s917sk7VS7p6Q/kfTfkr7LM0j6pKTvSPqmpKfZmFRJ0oM9jnM9XzwTn8+Q9EfVG1w4nutLOkLSx6TOkE8mSbfI1oM1KR1HScJA/tSSpD/lmDIASVeTdBdJd6scu0oCyDSRpH0NyPh8E0l/23RhhSTtI+nryNnYqQBkyzrr/Yz+uZKebl5AHwCmqyTpFyS9RdI5kr4n6W8kXad64YW8/AZJvyEpSrq3pHdYTtFBhzD3LfcZGMcNJZ0v6ceSfsm/dVtJ35b0ZElXqsxTLqffkLqjWU4l/bx/61OWM/Qix+clfV/Sv0m61tSxSbpNxo+32cL1Q3qMNfuypIe13g+nQNJfe37hpRMk/cj8vRJcGSKMu2XsNF+f5oh7nervRtepwL/pPk9vHU9O6/BzYZyvkvSqrTzLunQRyXtuT7Ffb5d0L8swsvyG2nNvgn8s02vb00SS3tuzgx+WlJyoSWT5v6OkO0i65qSLL9SLfyBpEcSQ9LPcc+p9Lk0kdTof+4E++gRyXBy/lcs3ssXHiGFEz8YoS7piy+RJOkXS/jZ6SwbYoJe/YRA555SWe5oBEuh9jaTHSPrshGuvKOk9Nshcj+F6gu97OUlvkvQDA4GikZf0ChuxR8KAvv6yki6DgyDpdEkfSN+VSNJLDJwZxxWyOec5/8yg4cW18Ul6nY3o8zym90v65dp1OUn6kKSDJe1ROWCkf5xy73VobA5r8zsy76+W9OrW5yK7IOl/7NgAlMYO5OQrkq7bcn9Jn5P0APPQg6bIgq+5gqSrDxzXkPR6SWcBJEfm4uMGqaz7Tfvn4eSYH94qiQjnIEmd/AB8MA44zsf42ptanpArvttvzCm03niUz/2WpAMlPUTSQyW91rKLc7qQlxaS9EBJX7Azz1gxHMgpjj3O6++1yim846NZTqXOIfrmwPw+zg7rByWdPAX8Wg8xr4kf+fzylvkw7zC3OOsLPea/Mzd7+rum+0n6S/P9rTI9dmsHKJ5UeyaDXtYH0P0T67/E1+hC/sZ3AOCp4BfevFztGXr6cCP87Pnk+e+fzctTJD0l+//9GO+U59sqSZuR90z3vNvrgj1FRjngK3gSHQBvVe37uvzj51myp7bH2OQpcnonSdfz/fa2s0ygBJ2B3vmnKXMv6fbWf+gZ+JeDz8zN7VrvZeCMDOwkaQfrx7e3Xv/TSmvY+CtLOtPOC3YVu0ymbpj6wDcTToz/iYCelmimFxZgS+QGD3cBfh3l4G98B9hsSoXakAIqDvK1H5X07NZFNeg9SdINiProQrq6mZyIBZFaoi94rDcauq8jvQg1EWuif6TS+DvzcoA/X8tj3G9knvFMMbi3HDmH6DuC8sCxMUqd8nmef/t6jowBPlBAV2mZHwOOPWrnAtIk/XvtvE2QwQnjf1D/fvzNzNw5HlMoAZfWawwCPtNyvvnyXyU9qvF8xvdbXjsM4gcbrwOcIAdE1Wr0nREew0Ht1t1Rl91thAAyuzm9z3co/qIBcySDCO8TJf3awHrBy3zHOXcYeR6ADQoLeVqJjNgJITo6KTIu6cWWExzfF2V67b8qjsGKnEp6KUd2j6qcjuhVgC/RdAw14Bf9VARp1jnoKZ4BoLuYaz7b6QAAcM5uI/NMpBfHopgRkHQzg9/RyK95ngzcip6S9MdkxkrPkc0hgAMQTgABh61PZBD5DgN2x4b7MZ/PRldZRpATeP2Zki7fcD2RubX52XJ1f6/Vylx7jlnHpczjGJFR4nyvMetMsGWH2pj8LAt5r/zGqLz7Xtidz2JPB+T9moBEy/Kpld8CB6zLP2vLKcEiA10yQwT7eC7kkYwuGVgAK/S+xqwwDg9rS3CPMqc0b/zOAf6umHm0M3jfFNmVOl1BQONZkj6dsMv2SjgG1gmTM8xky4mQ26bBi8j/zYpzVVLQZnRuwM3+qjbZlDcY7CaAuwC/knbsAeKu5qkiHESectALwINBb1K71s8OSEWRdUJqzwmidmZBkl5QitZZ8VLe8Ejf40iMqT+TLl1EjQwEYPoh4w3IRpAe0/ttgMFSdMSRDyJTqd5thXLgmwkXadx/kfRVp/aL1/v5WxXixQZ8/Vz8HvP40GxsKGX+9pCWte/TFoDvn9vDBmyi6C8vdRGO32fNHYnMvwPIPG7o2QzmMVSMAfABPdb/p1yFyDvfcU4R1OPoSF1KmFRiKeJL2UAt4ouCR7Z2tmML+OA54G1ABmlmFDWR22eW5ntMb/R4nBKBoudtRw+5xrnk3BX5NvglW1MEdgNrTgaGsXJ8IOOlsTkuySlRpMv0xoWRK8ppPj84y3YgWbd7ujyA8TL3GNcVR8+ywHXnSTrU2bd7D4yTlCiZOc75"
        s .= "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"
        s .= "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"
        s .= "uGuy6G48elLH3kVErnujQQKgyjwA8jEkk8i1OYCqVHuFwJ4QYxzrLp1pJniHlOZV2MXhkjQdLq8gI4R+OWorcrEOORICQDwixti9uc5bBWorBtnXAzaR01SPd8wUOTX4pqO6BFoxYOi2L60z9hpZb5Fp+Kp3P0DPJD3G59NCCMfGGNmRZxJZl5Hi5T6HT9Fhm54fZxcAwCm6e/JW5WST/JwasbcauNmeyW9CTevFzgjFuvASzfZ0pplmmmmmmWaaaaaZZppppplmmmmmmWaaaaaZLk30fzYuazLSN3Q+AAAAAElFTkSuQmCC"
    }
    if (tam = 16) {
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "eAc8BKecS997wa75S8bjz24FHxCNUMoHvH+XfLBr7Fo+KOaQfFCMHYTLst+RC8IZIF2nPLtvcyppsp5nr2Hz1RT6WD249lDHRBXK99sAkctxW1WhnISTWqigUUXvkdX2RlTPMCiImUWchC204q0IrWjz/CQtWdBA2OB704ozsgmh+bPB4mnIsZV13W59DjYhrrME8Z4I7lXPQvGelK3k/dgsZ7n/inawsODhgbhaAjRMlUOduvt5sMG1i/Myqq135trj5H3Lk4N7ThKeQuYBrCY9t1CMX0thYGxnjR+laO0dSCDRsWk9r7w3hQ7gAYRgsl7u35uzYAGPtQkQKlMZWRLXEPhGy6f2YJf8oDh5uYWu0493AXvgGCNAwh8KEcaNEuQswFe28ixYYUnozg9J2K/xoyqKQ5NKILRRbWo2dr0+sjGA/2+1t+0Su+YvZflyGyIIe4EXwBM4SGy2fFDsoXnu2ipXbQ52yQ+KvpHjAZ9O+xzhct1FCA4knDOBR3zPcuAJGRMKw9udJ5TLM6MKQ9NFX9lMETQvGWNslRjdN7hUHUrG68pyjwcDbDmDoZCvQOmro2KMTSWrBh/Kliyzn4oxfuJgeNcFJ2w4UXCjrOrBBq+5S7l86TEut3ycwGeoEG7z0RjjKrbW5ywoxvievXbM/CApckfP5QceL/p4WKMvX6Wc9IEcT48TniHmEe8z+xVJ5lQuwrsN7/v4XvqUvT/tvXVuW/s9fj6DJSXWf2Sr0ocZ9mN9pPrte+3boQiH46VzB47dqzy1yAcLFixYsGDBggULFixYsGDBggULFixYsGDBggULDi78FEhlg/iPKcRaAAAAAElFTkSuQmCC"
    }
    if (tam = 18) {
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
    }
    return s
}

; Sessao em uma linha curtinha, pro painelzinho.
TextoSessaoCurta() {
    global Minigames, Parries, Parries2, SJs, Vara, TotensUsados
    ms := SessaoAtualMs(), mins := ms // 60000
    b := "   " Chr(0x2022) "   "
    t := (mins >= 60 ? (mins // 60) "h" Format("{:02}", Mod(mins, 60)) : mins "min") b Minigames " peixes"
    if (ms >= 60000)
        t .= " (" Round(Minigames * 3600000 / ms) "/h)"
    if (Vara = "Oppressor")
        t .= b "parries " Parries "+" Parries2
    else if (Vara = "Black Fairy")
        t .= b "SJ " SJs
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
    UsarHover := CtlHover
    if (!UsarHover && IsObject(UI))
        UI.hover := ""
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

; "RButton" -> "Clique direito", "f" -> "F" (nome bonito pro painel).
NomeDaTecla(tecla) {
    static nomes := {"RButton": "Clique direito", "MButton": "Clique do meio", "XButton1": "Lateral 1"
        , "XButton2": "Lateral 2", "Space": "Espaço", "CapsLock": "Caps Lock", "Shift": "Shift"
        , "Ctrl": "Ctrl", "Alt": "Alt", "Tab": "Tab"}
    if (nomes.HasKey(tecla))
        return nomes[tecla]
    StringUpper, t, tecla
    return t
}

; O contrario: o nome do painel -> tecla que o AutoHotkey entende.
TeclaDoNome(nome) {
    static teclas := {"Clique direito": "RButton", "Clique do meio": "MButton", "Lateral 1": "XButton1"
        , "Lateral 2": "XButton2", "Espaço": "Space", "Caps Lock": "CapsLock", "Shift": "Shift"
        , "Ctrl": "Ctrl", "Alt": "Alt", "Tab": "Tab"}
    if (teclas.HasKey(nome))
        return teclas[nome]
    StringLower, t, nome
    return t
}

; Nome curtinho pra caber na teclinha do painel.
NomeCurtoTecla(tecla) {
    static curtos := {"RButton": "Clique dir.", "MButton": "Clique meio", "CapsLock": "Caps"}
    if (curtos.HasKey(tecla))
        return curtos[tecla]
    return NomeDaTecla(tecla)
}

; FISCHMACRO-FIM (nao apague esta linha: o atualizador confere que o arquivo veio inteiro)
