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
;  PASSO 17: HUD da Uki -> o marcador em cima da barra virou uma "lamina" estilo anime e a Uki
;            (mascote original) em cima do peixe, mudando de cara (feliz/focada/assustada/brava +
;            "PARRY!"); aponta o pixel exato do peixe e onde o macro quer parar a barra
;  PASSO 18: Kurone (mascote original, gotica e musical) no HUD da Black Fairy, com "JUDGEMENT!"
;            no Soul Judgement; imagens do HUD com paleta de 256 cores (arquivo menor)
;  PASSO 19: Koharu (mascote original, pescadora laranja/menta) nas varas normais; a Uki fica so
;            na Oppressor. Aba Configuracoes com
;            barrinhas de arrastar (tempo segurando o lancamento, espera depois do peixe, relancar).
;            Painel sem piscar (desenha direto e copia pra tela) e HUD mais fluido (ate 60 quadros/s,
;            mascote deslizando, balancinho, pulinho e estouro do PARRY!)
;  PASSO 20: galeria de temas (23 temas em 3 paginas: Aesthetic, Synthwave, Sakura, Galaxia, Aurora,
;            Por do sol, Pastel, Catppuccin, Dracula, Tokyo Night, Nord, Rose Pine, Gruvbox...) e o
;            tema "Sua imagem" (qualquer foto do PC de fundo, com Escurecer e Desfocar; a cor de
;            destaque sai da foto). O "Destaque ao passar o mouse" foi pra aba Configuracoes
;  PASSO 21: modo Automatico (primeiro da lista de varas): enquanto espera o peixe, olha a tela
;            do jeito de cada vara e se adapta sozinho ao minigame que aparecer (barra normal,
;            Oppressor ou Black Fairy). Lembra a ultima e mostra a "rodinha" no HUD quando adapta
;  PASSO 22: depois do peixe pesca de novo mais rapido: na vara normal e na Black Fairy o fim do
;            minigame e confirmado em 0,35s (era 0,6s; nos seus logs a barra nunca sumiu mais que
;            0,21s no meio do minigame), a espera padrao caiu pra 1,0s e, se o jogo ignorar o
;            lancamento logo depois do peixe, o macro aprende e espera um pouquinho mais (e vai
;            tirando de novo quando der certo). Som original quando o Automatico se adapta
;  PASSO 23: quando o Automatico se adapta, a roda dourada de 8 raios aparece grandona no meio da
;            tela girando o "tranco" de 1/8 de volta (liga/desliga no botao da roda, na aba Vara)
;  PASSO 24: (teste) Astraeus Serenade: o minigame e o normal, mas a barra e dourada na esquerda e
;            roxa na direita (nao branca). O modo "Vara normal" agora procura essa barra tambem
;  PASSO 25: 1) o macro nao "desiste" mais quando o peixe escapa da barra: na barra normal o branco SOME
;            quando o peixe sai, entao ele continua pela setinha, pelas pontas da barra ou pela fisica;
;            e o fim do minigame agora e confirmado pela hotbar (a moldura fica escondida o minigame todo)
;            2) Halibut Harpoon: segue o peixe e leva a barra pra cobrir tambem o "!" dos arpoes
;            3) o painel ficou so com o Automatico (troca a vara no jogo e pronto); as teclas especiais
;            da Oppressor e da Black Fairy trocam clicando nelas; uma foto da tela serve pras 4 varas
;  PASSO 26: Isana (mascote original, cacadora de arpao) na Halibut Harpoon: abaixa os oculos e aparece
;            "ARPAO!" quando tem "!"; a moldura da hotbar nao se perde mais em lugar claro (o branco do
;            cenario grudava na linha da moldura): o macro lembra o lugar dela e sabe separar os dois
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
EsperaDepois   := 1000    ; depois do minigame, espera a animacao do peixe antes de lancar (ms)
EsperaExtra    := 0       ; PASSO 22: o que o macro aprendeu que precisa a mais (o jogo ignorou o lancamento)
LancarAposPeixe := false, LancarOkSeguidos := 0
; nos seus videos o minigame aparece "firme" e some por ate 0,23s no meio dos efeitos do parry:
TempoAparecer  := 100     ; minigame precisa ficar na tela isso tudo pra contar que comecou (ms)
TempoSumir     := 600     ; e precisa sumir isso tudo pra contar que acabou (ms)
TempoSumirParry := 2000   ; logo depois de um parry os efeitos (PARRY!/MISS) escondem o minigame
TempoSumirRapido := 350   ; PASSO 22: vara normal e Black Fairy (a barra nao "pisca" no meio do minigame)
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
FO := ""                  ; PASSO 25: o que o macro sabia da barra quando o peixe escapou (veja FO_Procurar)
HB_Vista := ""            ; PASSO 25: onde fica a moldura da vara na hotbar (pra confirmar o fim do minigame)
HB_Lugares := []          ; PASSO 26: os ultimos lugares onde a moldura apareceu (cada slot tem o seu)

; ---------------- HALIBUT HARPOON (passo 25) ----------------
; Medido no seu video (tela 1920x1080). A foto comeca na bolinha do "!" e termina na barra.
HA_Y0 := 856              ; primeira linha da foto
HA_Y1 := 932              ; ultima linha
HA_TrilhoE := 566, HA_TrilhoD := 1360   ; paredes do trilho
HA_AlturasMarca := [860, 866, 872, 878, 882]   ; alturas onde procura a bolinha do "!"
HA_LinhasMarca := []      ; (onde comeca cada uma dentro da foto; feito no Calibrar)
HA_Segurar := 700         ; ms: os arpoes acertam ate ~0,6s depois que o "!" some
HA_Larg := []             ; ultimas larguras da barra
HA_MarcaX := -1, HA_MarcaT := 0, HA_MarcaN := 0   ; onde ta o "!", quando foi visto e quantas vezes
HA_PxX := -1, HA_PxT := 0, HA_PxV := 0            ; velocidade do peixe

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
Vara := "Normal"                        ; a vara que o Automatico ta usando agora
AutoUltima := "Normal"                   ; a ultima vara em que o Automatico se adaptou
AutoAdaptacoes := 0, AutoAdaptouT := 0   ; quantas vezes adaptou nessa sessao / quando (pro HUD)
SomAdaptar := true                       ; PASSO 22: toca o som quando o Automatico se adapta
RodaGrande := true                       ; PASSO 23: mostra a roda grandona no meio da tela
RodaHwnd := 0
AstraOn := false, A_LargB := []          ; PASSO 24: tava vendo a barra da Astraeus? / larguras dela
AutoCand := "", AutoCandN := 0          ; vara que o Automatico ta "desconfiando" (e quantas vezes viu)
ModoPerfil := "", CapHMax := 0           ; onde cada vara olha na tela (feito no Calibrar)
; Os minigames que o macro conhece ("Normal" = qualquer vara com a barra branca), na ordem em que o
; Automatico desempata: a Halibut e a Oppressor "acendem" a Black Fairy, por isso vem antes dela.
OrdemVaras := ["Halibut", "Oppressor", "Black Fairy", "Normal"]
TeclaPadrao := {"Oppressor": "RButton", "Black Fairy": "f"}   ; tecla especial (padrao); as outras nao usam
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
VersaoMacro := "26"       ; nome da versao (aparece no painel)
BuildMacro := 26          ; numero da versao: so cresce. O macro compara com o do versao.txt no GitHub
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
Tema := "oceano"          ; PASSO 16: visual do painel - muda na aba Aparencia (PASSO 20: galeria de temas)
TemaImagem := ""          ; PASSO 20: a foto do tema "Sua imagem" (caminho no PC)
ImgEscurecer := 45        ; quanto escurece a foto (%), pro texto aparecer
ImgDesfocar := true       ; desfoca a foto (fica com cara de vidro)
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
CapDC := 0, CapBase := 0, CapBits := 0, CapY0 := 0   ; "camera" do macro (preparada na funcao CapturaIniciar)
MarcaUlt := {}        ; ultima posicao de cada marcador colorido
CaixaVerde := false   ; o marcador da caixa ta verde (brilhando)?
HUD_Y0 := 806, HUD_ALT := 96   ; PASSO 17: faixa da tela do HUD da Uki (1080p): fora do que o macro fotografa
HudHwnd := 0, HudG := 0, HudDC := 0, HudBmp := 0, HudImgs := "", HudVisivel := false, HudSJT := 0, HudVistoT := 0, HudChave := ""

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
    Avisar("ligado.")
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
        if (Etapa = "ESPERAR" || Etapa = "INICIO" || Resgate) {
            AutoSondar((Etapa = "INICIO") ? 1 : 3)   ; PASSO 21: Automatico - olha do jeito de todas as varas
            t1 := Agora()
            if (Resgate && MinigameOn && Vara != AutoUltima)
                AutoAdaptou()                        ; PASSO 25: tava jogando do jeito errado: troca no meio
        } else {
            Capturar()      ; tira a "foto" da faixa do minigame
            t1 := Agora()
            VerMinigame()   ; acha barra e peixe (do jeito de cada vara: Oppressor, Black Fairy ou normal)
        }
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
        limiteSumir := (Ret != "" || (UltimoParryT && A_TickCount - UltimoParryT < 2500)) ? TempoSumirParry
            : (Vara = "Oppressor") ? TempoSumir : TempoSumirRapido   ; PASSO 22
        MinigameAcabou := false, Resgate := false
        if (Etapa = "MINIGAME" && SumiuDesde) {      ; PASSO 25: a hotbar confirma se acabou mesmo
            MinigameAcabou := FimDoMinigame(A_TickCount - SumiuDesde, limiteSumir)
            Resgate := (!MinigameAcabou && A_TickCount - SumiuDesde > limiteSumir)   ; nao acabou: olha do jeito de todas
        }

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
            if (LancarAposPeixe && pegou != -1)   ; PASSO 22: aprende quanto esperar depois do peixe
                AprenderEspera(pegou = 1)
            LancarAposPeixe := false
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
                    Sleep, 400                   ; da um tempinho e lanca de novo (continua na etapa LANCAR)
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
                else if (Vara = "Halibut")
                    Alvo := AlvoHalibut()        ; PASSO 25: o peixe e o "!" dentro da barra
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
                Minigames++, Resgate := false
                Anotar("minigame " Minigames " acabou (" UI_NomeVara(Vara) "): " Round((A_TickCount - EtapaT) / 1000, 1) "s, peixe dentro da barra " UltimoDentro "%")
                if (GravarLog)
                    SalvarLog()                  ; joga as anotacoes desse minigame no arquivo
                MudarEtapa("DEPOIS")
            }
        }
        else if (Etapa = "DEPOIS") {
            if (A_TickCount - EtapaT >= EsperaDepois + EsperaExtra) {   ; deu tempo da animacao do peixe
                LancarAposPeixe := true          ; PASSO 22: o proximo lancamento e o "logo depois do peixe"
                MudarEtapa("LANCAR")
            }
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
    ; PASSO 21: prepara o jeito de olhar das 3 varas de uma vez (o Automatico troca na hora)
    ModoPerfil := {"Oppressor": {y: CapY, h: CapH, te: TrilhoE, td: TrilhoD}}
    ModoPerfil["Black Fairy"] := {y: Round(cy + ch - (1080 - BF_Y0) * S), h: Round((BF_LinhaPeixe - BF_Y0) * S) + 1
        , te: Round((BF_TrilhoE - FaixaE) * S), td: Round((BF_TrilhoD - FaixaE) * S)}
    ModoPerfil["Normal"] := {y: Round(cy + ch - (1080 - N_LinhaT) * S), h: Round((N_LinhaB - N_LinhaT) * S) + 1
        , te: Round((N_TrilhoE - FaixaE) * S), td: Round((N_TrilhoD - FaixaE) * S)}
    ModoPerfil["Halibut"] := {y: Round(cy + ch - (1080 - HA_Y0) * S), h: Round((HA_Y1 - HA_Y0) * S) + 1
        , te: Round((HA_TrilhoE - FaixaE) * S), td: Round((HA_TrilhoD - FaixaE) * S)}
    HA_LinhasMarca := []
    for i, f in HA_AlturasMarca
        HA_LinhasMarca.Push(Round((f - HA_Y0) * S) * CapW)
    ; PASSO 25: uma foto so, que cobre as linhas de todas as varas (cada uma olha o pedaco dela)
    CapY0 := 999999, CapHMax := 0
    for i, f in ModoPerfil
        CapY0 := Min(CapY0, f.y)
    for i, f in ModoPerfil
        CapHMax := Max(CapHMax, f.y + f.h - CapY0)
    N_Larg := [], HA_Larg := [], FO := ""
    if (true) {                                     ; PASSO 8: a Black Fairy olha outras linhas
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
    AplicarModo(Vara)                               ; o jeito da vara atual (normal: PASSO 15)
    Divisorias := []
    for i, f in Divisorias1080
        Divisorias.Push((f - FaixaE) * S)
    MarcaY := Round(cy + ch - (1080 - 866) * S)     ; altura dos marcadores (acima do trilho)
    TelaTxt := cw "x" ch
    TelaCheia := (Abs(cw / ch - 16 / 9) <= 0.06)       ; PASSO 13.1: tela cheia 16:9 (ex.: 1920x1080)?
    TelaAviso := TelaCheia ? "" : "AVISO: Roblox fora da tela cheia (" TelaTxt ") - aperta F11 no Roblox"
    CapturaIniciar(CapW, CapHMax)                   ; PASSO 21: cabe a foto de qualquer vara
    AplicarModo(Vara)                               ; (agora que a foto existe, aponta pro pedaco dessa vara)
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

; PASSO 21: olha do jeito dessa vara (de onde tira a foto e onde fica o trilho dentro dela).
AplicarModo(m) {
    global ModoPerfil, CapY, CapH, TrilhoE, TrilhoD, CapBits, CapBase, CapY0, CapW
    p := ModoPerfil[m]
    if (!IsObject(p))
        p := ModoPerfil["Normal"]
    CapY := p.y, CapH := p.h, TrilhoE := p.te, TrilhoD := p.td
    CapBits := CapBase ? CapBase + (CapY - CapY0) * CapW * 4 : 0   ; PASSO 25: o pedaco dessa vara na foto unica
}

; PASSO 21: troca a vara em uso (Automatico): jeito de olhar, tecla especial e mascote do HUD.
AjustarModo(m) {
    global Vara, TeclaParry, TeclaDaVara, N_Larg, HA_Larg
    if (Vara = m)
        return
    Vara := m
    TeclaParry := TeclaDaVara[m]
    AplicarModo(m)
    N_Larg := [], HA_Larg := []                     ; memoria da largura da barra
}

; PASSO 21: Automatico. Olha a foto do jeito de todas as varas e ve quem enxerga um minigame. Prioridade:
; a da lista OrdemVaras (parte do minigame da Oppressor "acende" a guitarra da Black Fairy, mas o
; contrario nunca acontece; a barra normal e a Halibut so acendem nelas mesmas - testado nas gravacoes).
; Pra trocar de vara precisa ver a outra "precisa" vezes seguidas (um quadro estranho nao engana);
; enquanto nao tem certeza, finge que nao viu minigame (nao comeca a jogar do jeito errado).
; No fim deixa a foto analisada (MinigameOn, BarraE, PeixeX...) do jeito da vara escolhida.
AutoSondar(precisa := 3) {
    global Vara, MinigameOn, AutoCand, AutoCandN, OrdemVaras
    base := Vara, viu := {}
    Capturar(true)                                  ; PASSO 25: uma foto so pra todas
    for i, m in OrdemVaras {
        if (m = base)
            continue
        AjustarModo(m)
        VerMinigame()
        viu[m] := MinigameOn
    }
    AjustarModo(base)                               ; a vara atual por ultimo: os numeros ficam dela
    VerMinigame()
    viu[base] := MinigameOn
    achou := ""
    for i, m in OrdemVaras
        if (achou = "" && viu[m])
            achou := m
    if (achou = "" || achou = base) {
        AutoCandN := 0
        return achou
    }
    if (achou = AutoCand)
        AutoCandN++
    else
        AutoCand := achou, AutoCandN := 1
    if (AutoCandN < precisa) {                      ; ainda nao tem certeza: espera mais um pouco
        MinigameOn := false
        return ""
    }
    AutoCandN := 0
    AjustarModo(achou)                              ; adapta!
    VerMinigame()
    return achou
}

; PASSO 22: o 1o lancamento depois do peixe deu certo (ok) ou o jogo ignorou (ainda tava na animacao).
; Ignorou: espera 0,2s a mais da proxima vez. 15 certos seguidos: tenta 0,1s a menos.
AprenderEspera(ok) {
    global EsperaExtra, LancarOkSeguidos
    if (!ok) {
        EsperaExtra := Min(EsperaExtra + 200, 1500), LancarOkSeguidos := 0
        Anotar("o jogo ignorou o lancamento logo depois do peixe - agora espero +" EsperaExtra "ms")
        return
    }
    LancarOkSeguidos++
    if (LancarOkSeguidos >= 15 && EsperaExtra > 0) {
        EsperaExtra := Max(EsperaExtra - 100, 0), LancarOkSeguidos := 0
        Anotar("15 lancamentos certos seguidos - espera extra caiu pra " EsperaExtra "ms")
    }
}

; PASSO 22: som original da adaptacao (fica guardado na pasta temporaria do Windows).
TocarSomAdaptou() {
    static arq := ""
    if (arq = "") {
        arq := A_Temp "\FischMacro_adaptou_22.wav"
        if (!FileExist(arq)) {
            b64 := SomAdaptouB64()
            n := 0
            DllCall("crypt32\CryptStringToBinaryW", "Str", b64, "UInt", 0, "UInt", 1, "Ptr", 0, "UInt*", n, "Ptr", 0, "Ptr", 0)
            VarSetCapacity(bin, n, 0)
            DllCall("crypt32\CryptStringToBinaryW", "Str", b64, "UInt", 0, "UInt", 1, "Ptr", &bin, "UInt*", n, "Ptr", 0, "Ptr", 0)
            f := FileOpen(arq, "w")
            if (IsObject(f)) {
                f.RawWrite(bin, n)
                f.Close()
            }
        }
    }
    SoundPlay, %arq%                                ; toca sem travar o macro
}

; PASSO 21: o minigame comecou numa vara diferente da ultima: avisa e lembra.
AutoAdaptou() {
    global
    if (Vara = AutoUltima)
        return
    Anotar("Automatico: adaptei de " UI_NomeVara(AutoUltima) " pra " UI_NomeVara(Vara))
    AutoUltima := Vara, AutoAdaptacoes++, AutoAdaptouT := A_TickCount
    if (SomAdaptar)
        TocarSomAdaptou()                           ; PASSO 22
    if (RodaGrande)
        RodaIniciar()                               ; PASSO 23
    IniWrite, %AutoUltima%, %ArquivoIni%, Auto, Ultima
    IniWrite, % SomAdaptar ? 1 : 0, %ArquivoIni%, Auto, Som
    IniWrite, % RodaGrande ? 1 : 0, %ArquivoIni%, Auto, Roda
}

; Prepara um "papel fotografico" na memoria pra receber a foto da tela.
CapturaIniciar(w, h) {
    global CapDC, CapBMP, CapBase, CapOld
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
        , "Ptr*", CapBase, "Ptr", 0, "UInt", 0, "Ptr")   ; CapBase = endereco dos pixels
    CapOld := DllCall("SelectObject", "Ptr", CapDC, "Ptr", CapBMP, "Ptr")
    DllCall("ReleaseDC", "Ptr", 0, "Ptr", hdcTela)
}

; Copia o pedaco da tela pro "papel" (bem mais rapido que ler pixel por pixel da tela).
Capturar(tudo := false) {
    global CapDC, CapX, CapY, CapW, CapH, CapY0, CapHMax
    y := tudo ? CapY0 : CapY, h := tudo ? CapHMax : CapH     ; PASSO 25: a foto inteira ou so o pedaco da vara
    hdcTela := DllCall("GetDC", "Ptr", 0, "Ptr")
    DllCall("gdi32\BitBlt", "Ptr", CapDC, "Int", 0, "Int", y - CapY0, "Int", CapW, "Int", h
        , "Ptr", hdcTela, "Int", CapX, "Int", y, "UInt", 0x00CC0020)   ; 0x00CC0020 = copiar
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
        BarraE := -1, BarraD := -1, PeixeX := -1, PeixePerdido := 0, BarraLarg := 0
        if (Etapa != "MINIGAME")             ; PASSO 25: no meio do minigame nao esquece a largura
            N_Larg := []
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
        PeixeX := (BarraE + BarraD) / 2, PeixePerdido := (Etapa = "MINIGAME") ? 10 : 0   ; comeca no meio da barra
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

; PASSO 24: barra branca ou a da Astraeus? Comeca pela que viu na ultima foto.
VerNormalOuAstraeus() {
    global
    local antX, antP, antE, antD, ok
    antX := PeixeX, antP := PeixePerdido, antE := BarraE, antD := BarraD, ok := false
    if (AstraOn)
        ok := VerAstraeus(antX, antP, antE, antD)
    if (!ok && VerNormal())
        ok := true, AstraOn := false, A_LargB := []
    if (!ok && !AstraOn && VerAstraeus(-1, 0, -1, -1))
        ok := true, AstraOn := true
    if (Etapa != "MINIGAME") {
        if (!ok)
            AstraOn := false, A_LargB := []
        return ok
    }
    if (ok) {
        FO_Guardar()                                ; PASSO 25: lembra de tudo, caso o peixe escape
        return true
    }
    return FO_Procurar()                            ; PASSO 25: o branco sumiu - o peixe saiu da barra?
}

; PASSO 24: barra da Astraeus Serenade: ponta esquerda dourada (D8C55B), ponta direita roxa
; (9E59FF) e peixe marrom-acinzentado (98816E) ou o cinza-azulado de sempre.
; antX/antP/antE/antD = peixe e barra da foto anterior (o VerNormal apaga os dele quando nao acha nada).
VerAstraeus(antX, antP, antE, antD) {
    global
    local x, k, px, r, g, b, n, linB, our, rox, pei, esc, nO, nR, E, D, w, fS, lastF, fw, cands, Pk, cK
    local dentro, fora, L, i, c, melhor
    linB := (CapH - 1) * CapW, n := TrilhoD - TrilhoE + 1
    E := -1, D := -1, nO := 0, nR := 0, fS := -1, lastF := -1, cands := [], Pk := [], Pk[0] := 0, cK := 0
    x := TrilhoE
    while (x <= TrilhoD + 2) {
        our := false, rox := false, pei := false, esc := false
        if (x <= TrilhoD) {
            Loop, 2                              ; linha do trilho e linha da barra
            {
                k := A_Index
                px := NumGet(CapBits + ((k = 1 ? 0 : linB) + x) * 4, 0, "UInt")
                r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
                if (Abs(r - 0xD8) <= 14 && Abs(g - 0xC5) <= 14 && Abs(b - 0x5B) <= 14)
                    our := true
                else if (Abs(r - 0x9E) <= 14 && Abs(g - 0x59) <= 14 && b >= 0xF1)
                    rox := true
                else if (k = 1) {
                    if ((Abs(r - 0x98) <= 20 && Abs(g - 0x81) <= 20 && Abs(b - 0x6E) <= 20)
                        || (Abs(r - 0x43) <= 12 && Abs(g - 0x4B) <= 12 && Abs(b - 0x5B) <= 12))
                        pei := true
                    else if (Max(r, g, b) <= 0x5C)
                        esc := true
                }
            }
            if (our) {
                nO++
                if (E < 0)
                    E := x
            }
            if (rox)
                nR++, D := x
            cK += esc, Pk[x - TrilhoE + 1] := cK
        }
        if (pei) {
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
    MinigameOn := false
    w := D - E + 1
    if (nO >= 6 * S && nR >= 6 * S && w >= 60 * S && w <= 0.97 * n) {
        dentro := Pk[D - TrilhoE + 1] - Pk[E - TrilhoE], fora := cK - dentro
        MinigameOn := (dentro <= 0.15 * w && (n - w < 30 * S || fora >= 0.6 * (n - w)))
    }
    CaixaE := -1, CaixaD := -1, CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    if (!MinigameOn) {
        BarraE := -1, BarraD := -1, PeixeX := -1, PeixePerdido := 0, BarraLarg := 0
        return false
    }
    ; largura de verdade: peixe ou estrela em cima da ponta esconde um pedaco da barra
    L := A_LargB.Length() ? Mediana(A_LargB) : w
    if (w >= L - 3 * S || A_LargB.Length() < 5) {
        A_LargB.Push(w)
        if (A_LargB.Length() > 15)
            A_LargB.RemoveAt(1)
    } else if (antE >= 0) {                        ; ficou curta: confia na ponta que menos "pulou"
        if (Abs(E - antE) <= Abs(D - antD))
            D := Min(TrilhoD, E + L - 1)
        else
            E := Max(TrilhoE, D - L + 1)
    }
    BarraE := E, BarraD := D, BarraLarg := D - E + 1
    PeixeX := (antX >= 0) ? antX : (E + D) / 2, PeixePerdido := antP
    melhor := ""
    for i, c in cands
        if (melhor = "" || Abs(c - PeixeX) < Abs(melhor - PeixeX))
            melhor := c
    if (melhor != "" && (Abs(melhor - PeixeX) <= 80 * S || PeixePerdido >= 10))
        PeixeX := melhor, PeixePerdido := 0
    else
        PeixePerdido++
    return true
}

; ============================================================
;  PEIXE FORA DA BARRA (PASSO 25)
; ============================================================
; Na barra normal, quando o peixe escapa a barra branca SOME (sobra so a setinha cinza dentro dela).
; Antes o macro achava que o minigame tinha acabado. Agora ele continua jogando "sem o branco":
;   1. o trilho escuro e o peixe continuam na tela -> o minigame nao acabou
;   2. a setinha cinza fica sempre na mesma distancia da ponta -> da pra calcular onde a barra ta
;   3. sem setinha: procura as duas pontas da barra (o degrau de cor) perto de onde ela devia estar
;   4. nem isso: calcula pela fisica (o macro sabe quando segurou e quando soltou o clique)
; FO guarda o que ele sabia na ultima foto boa: L = largura, X = peixe, C = meio da barra...

; Chamado a cada foto em que a barra branca (ou a da Astraeus) apareceu direitinho.
FO_Guardar() {
    global
    local agora
    agora := Agora()
    if (!IsObject(FO))
        FO := {fora: 0, vezes: 0}
    if (FO.fora) {
        Anotar("o peixe saiu da barra - continuei jogando e a barra voltou " Round((agora - FO.fora) / 1000, 1) "s depois")
        FO.fora := 0
    }
    FO.L := AstraOn ? (A_LargB.Length() ? Mediana(A_LargB) : BarraLarg) : (N_Larg.Length() ? Mediana(N_Larg) : BarraLarg)
    FO.C := (BarraE + BarraD) / 2, FO.v := VelBarra, FO.X := PeixeX
    FO.t := agora, FO.tC := agora, FO.tX := agora, FO.tM := agora, FO.ev := agora, FO.mT := 0, FO.nFora := 0
    FO.perto := (Min(PeixeX - BarraE, BarraD - PeixeX) < 30 * S)      ; o peixe tava quase saindo?
}

; A barra branca sumiu: acha a barra e o peixe de outro jeito. Devolve true se o minigame continua.
FO_Procurar() {
    global
    local agora, larg, n, x, px, r, g, b, mx, mn, ehF, ehC, cK, Pk, fS, lastF, fw, k, conf, cands
    local lin8, l5, l11, l17, a0, comp, sEsq, sDir, dist, mE, m2, porSeta, pE, raio, e2, d2, q1, q2, nota, notaMax
    local perto, i, c, meio, esq, dirt, dentroK, foraN, frac, forte, melhor, lim, minC, maxC
    MinigameOn := false
    BarraE := -1, BarraD := -1, BarraLarg := 0
    CaixaE := -1, CaixaD := -1, CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    if (!IsObject(FO) || !FO.t)
        return false
    agora := Agora(), larg := FO.L, n := TrilhoD - TrilhoE + 1
    if (agora - FO.t > 12000 || larg < 40 * S)             ; 12s sem ver o branco: ai acabou mesmo
        return false
    FO_Andar(agora)                                         ; onde a barra devia estar agora (fisica)

    ; ---- passa pelo trilho: conta o escuro, acha o peixe (cinza-azulado) e as setinhas (cinza) ----
    lin8 := Round(8 * S) * CapW, l5 := Round(5 * S) * CapW, l11 := Round(11 * S) * CapW, l17 := Round(17 * S) * CapW
    cK := 0, Pk := [], Pk[0] := 0, fS := -1, lastF := -1, cands := [], a0 := -1, sEsq := -1, sDir := -1
    x := TrilhoE
    while (x <= TrilhoD + 2) {
        ehF := false, ehC := false
        if (x <= TrilhoD) {
            px := NumGet(CapBits + x * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            mx := Max(r, g, b)
            if (mx <= 0x70 && b - r >= 0x0A && b >= 0x4C && g >= r && r >= 0x30)
                ehF := true
            else if (mx <= 0x5C)
                cK++
            Pk[x - TrilhoE + 1] := cK
            px := NumGet(CapBits + (lin8 + x) * 4, 0, "UInt")          ; altura do meio da setinha
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            mx := Max(r, g, b), mn := Min(r, g, b)
            ehC := (mx >= 0x74 && mx <= 0x9A && mx - mn <= 0x0A)
        }
        if (ehF) {
            if (fS < 0)
                fS := x
            lastF := x
        } else if (fS >= 0 && x - lastF > 1) {
            fw := lastF - fS + 1
            if (fw >= 4 * S && fw <= 14 * S) {
                k := (fS + lastF) // 2                         ; confere nas outras alturas (o peixe e um risco em pe)
                conf := FO_CorPeixe(l5 + k) + FO_CorPeixe(l11 + k) + FO_CorPeixe(l17 + k)
                if (conf >= 2)
                    cands.Push((fS + lastF) / 2)
            }
            fS := -1
        }
        if (ehC) {
            if (a0 < 0)
                a0 := x
        } else if (a0 >= 0) {
            comp := x - a0
            if (comp >= 20 * S && comp <= 35 * S) {
                k := FO_LadoSeta(a0, x - 1)
                if (k = 1)
                    sEsq := a0
                else if (k = 2)
                    sDir := x - 1
            }
            a0 := -1
        }
        x++
    }

    ; ---- onde ta a barra? 1o a setinha (distancia da ponta medida no video: 5% da largura + 6px) ----
    mE := "", porSeta := false, dist := 0.05 * larg + 6 * S, pE := FO.C - larg / 2
    if (sEsq >= 0)
        mE := sEsq - dist, porSeta := true
    if (sDir >= 0) {
        m2 := sDir + dist - larg + 1
        if (mE = "" || Abs(m2 - pE) < Abs(mE - pE))
            mE := m2
        porSeta := true
    }
    if (porSeta && (mE < TrilhoE - 14 * S || mE + larg > TrilhoD + 14 * S))
        mE := "", porSeta := false                              ; nao cabe no trilho: nao era a setinha
    ; ---- 2o: as duas pontas (um degrau de cor em E e outro em E + largura, perto do lugar previsto) ----
    if (mE = "") {
        raio := Round((40 + Min(60, (agora - FO.tM) * 0.15)) * S), notaMax := 0
        Loop, % raio * 2 + 1
        {
            e2 := Round(pE) - raio + A_Index - 1, d2 := e2 + Round(larg) - 1
            if (e2 < TrilhoE - 3 || d2 > TrilhoD + 3)
                continue
            perto := 0                                          ; peixe colado numa ponta: vale a outra ponta
            for i, c in cands
                perto := (Abs(c - e2) <= 13 * S) ? 1 : (Abs(c - d2) <= 13 * S) ? 2 : perto
            q1 := (e2 <= TrilhoE + 2 || perto = 1) ? 999 : FO_Degrau(e2)
            if (q1 < 30)
                continue
            q2 := (d2 >= TrilhoD - 2 || perto = 2) ? 999 : Max(FO_Degrau(d2 - 1), FO_Degrau(d2), FO_Degrau(d2 + 1), FO_Degrau(d2 + 2))
            if (q2 < 30 || (q1 = 999 && q2 = 999))
                continue
            nota := Min(q1, q2, 200) - Abs(e2 - pE) * 0.6
            if (nota > notaMax)
                notaMax := nota, mE := e2
        }
    }
    minC := TrilhoE + larg / 2, maxC := TrilhoD - larg / 2
    if (mE != "") {                                             ; achou: corrige a conta da fisica
        meio := Max(minC, Min(maxC, mE + (larg - 1) / 2))
        if (FO.mT && agora - FO.mT >= 5 && agora - FO.mT <= 120)
            FO.v := FO.v * 0.5 + 0.5 * Max(-900 * S, Min(900 * S, (meio - FO.mC) * 1000 / (agora - FO.mT)))
        FO.mC := meio, FO.mT := agora, FO.tM := agora, FO.C := meio
    }

    ; ---- o minigame ainda ta na tela? (trilho escuro em volta + peixe, setinha ou as pontas) ----
    esq := Max(TrilhoE, Round(FO.C - larg / 2)), dirt := Min(TrilhoD, esq + Round(larg) - 1)
    dentroK := Pk[dirt - TrilhoE + 1] - Pk[esq - TrilhoE]
    foraN := n - (dirt - esq + 1) - (cands.Length() ? 12 * S : 0)
    frac := (foraN > 30 * S) ? (cK - dentroK) / foraN : 1
    forte := (cands.Length() || porSeta)
    if (frac >= 0.6 && (forte || (mE != "" && agora - FO.ev < 500)))
        FO.ev := agora, FO.nFora++, MinigameOn := true
    else if (frac >= 0.6 && FO.nFora >= 3 && agora - FO.ev < 250)
        MinigameOn := true                                      ; so piscou
    if (!MinigameOn) {
        PeixeX := -1, PeixePerdido := 0
        return false
    }

    ; ---- o peixe: o candidato mais perto de onde ele tava ----
    melhor := "", lim := (80 + (agora - FO.tX) * 0.8) * S
    for i, c in cands
        if (melhor = "" || Abs(c - FO.X) < Abs(melhor - FO.X))
            melhor := c
    if (melhor != "" && Abs(melhor - FO.X) <= lim)
        FO.X := melhor, FO.tX := agora
    BarraE := esq, BarraD := dirt, BarraLarg := dirt - esq + 1, PeixeX := FO.X, PeixePerdido := 0
    if (!FO.fora)
        FO.fora := agora, FO.vezes++
    if (FO.nFora = 2 || FO.nFora = 12)
        FO_Foto()                                               ; guarda uma fotinho (pra conferir as cores)
    return true
}

; Fisica da barra: do ultimo instante conhecido ate agora, com os cliques que o macro mandou.
FO_Andar(agora) {
    global
    local t, acel, vmax, c, v, minC, maxC
    acel := Aceleracao * S, vmax := 900 * S, c := FO.C, v := FO.v, t := Max(FO.tC, agora - 500)
    minC := TrilhoE + FO.L / 2, maxC := TrilhoD - FO.L / 2
    while (t < agora) {
        v += (CliqueEm(t - Atraso) ? acel : -acel) * 0.004
        v := Max(-vmax, Min(vmax, v)), c += v * 0.004
        if (c < minC)
            c := minC, v := Max(v, 0)
        if (c > maxC)
            c := maxC, v := Min(v, 0)
        t += 4
    }
    FO.C := c, FO.v := v, FO.tC := agora
}

; Esse ponto da foto tem a cor do peixe? (1/0)
FO_CorPeixe(pos) {
    global CapBits
    px := NumGet(CapBits + pos * 4, 0, "UInt")
    r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
    return (r >= 0x30 && b <= 0x70 && b - r >= 0x0A && b >= 0x4C && g >= r) ? 1 : 0
}

; A setinha entre x1 e x2 aponta pra que lado? 1 = esquerda, 2 = direita, 0 = nao e setinha.
; (a cabeca dela e um "V" deitado: 6px acima e abaixo do meio so tem cinza perto da ponta)
FO_LadoSeta(x1, x2) {
    global CapBits, CapW, S
    ne := 0, nd := 0, linhas := 0
    for i, dy in [2, 14] {
        base := CapBits + Round(dy * S) * CapW * 4, me := 0, md := 0, x := x1
        while (x <= x2) {
            px := NumGet(base + x * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            if (Max(r, g, b) >= 0x74 && Max(r, g, b) <= 0x9A && Max(r, g, b) - Min(r, g, b) <= 0x0A)
                me += (x - x1 < 14 * S), md += (x2 - x < 14 * S)
            x++
        }
        ne += me, nd += md, linhas += (me + md >= 2)
    }
    if (linhas < 2)
        return 0
    return (ne >= nd + 3) ? 1 : (nd >= ne + 3) ? 2 : 0
}

; O quanto a cor muda de um lado pro outro da coluna x (olha 2 alturas e fica com a menor).
FO_Degrau(x) {
    global CapBits, CapW, S
    menor := 999
    for i, dy in [5, 17] {
        base := CapBits + (Round(dy * S) * CapW + x) * 4
        p := NumGet(base - 8, 0, "UInt"), q := NumGet(base + 4, 0, "UInt")
        dif := Abs(((p >> 16) & 0xFF) - ((q >> 16) & 0xFF)) + Abs(((p >> 8) & 0xFF) - ((q >> 8) & 0xFF)) + Abs((p & 0xFF) - (q & 0xFF))
        menor := Min(menor, dif)
    }
    return menor
}

; Guarda uma fotinho da barra com o peixe fora (no maximo 8 por vez que abre o macro, so no seu PC).
FO_Foto() {
    global S, CapX, CapW, CapY, GravarLog, LogN
    static cam := "", tiradas := 0
    if (!GravarLog || tiradas >= 8)
        return
    if (!IsObject(cam) || cam.w != CapW) {
        if (IsObject(cam))
            ApagarCamera(cam)
        cam := NovaCamera(CapW, Round(100 * S))
    }
    cam.x := CapX, cam.y := CapY - Round(46 * S), tiradas++        ; da altura 870 ate 970
    FotografarCamera(cam)
    pasta := A_ScriptDir "\FischMacro_flagrantes"
    FileCreateDir, %pasta%
    FormatTime, hora, , ddMM_HHmmss
    SalvarBMP(pasta "\fora_" hora "_mg" LogN "_" tiradas ".bmp", cam.bits, cam.w, cam.h)
}

; O minigame acabou MESMO? A moldura branca da hotbar fica escondida durante o minigame inteiro e volta
; assim que ele acaba (conferido nas gravacoes de todas as varas). Devolve 1 = a moldura ta la (acabou),
; 0 = ta escondida (ainda ta no minigame), -1 = nao sei (nunca vi a moldura nessa rodada).
HotbarVoltou() {
    global HotbarCam, HB_Vista, ConferirVara, HotbarDesistiu
    if (!ConferirVara || HotbarDesistiu || !IsObject(HB_Vista) || !IsObject(HotbarCam))
        return -1
    cam := HotbarCam
    if (cam.w != HB_Vista.w || cam.h != HB_Vista.h)
        return -1
    FotografarCamera(cam)
    return MolduraNoLugar(cam, HB_Vista) ? 1 : 0
}

; Decide se o minigame acabou (sumiuMs = ha quanto tempo a barra nao aparece, normal = espera de sempre).
FimDoMinigame(sumiuMs, normal) {
    global FO, Vara, SumiuDesde
    static ultT := 0, seguidas := 0, desde := 0, fotos := 0
    if (SumiuDesde != desde)                                    ; sumiu agora: comeca a contar
        desde := SumiuDesde, fotos := 0, seguidas := 0, ultT := 0
    fotos++                                                     ; se o PC engasgar, o tempo passa sem foto nenhuma:
    if (sumiuMs < 120 || fotos < 4)                             ; so vale depois de olhar algumas vezes
        return false
    if (A_TickCount - ultT < 40)                                ; confere de 40 em 40ms
        return false
    ultT := A_TickCount, volta := HotbarVoltou()
    if (volta = 1) {                                            ; a hotbar voltou (2 olhadas seguidas): acabou
        seguidas++
        return (seguidas >= 2 && sumiuMs >= 160)
    }
    seguidas := 0
    if (fotos < 12)
        return false
    desconfiado := (Vara = "Normal" && IsObject(FO) && (FO.fora || FO.perto))   ; sumiu com o peixe na ponta
    if (volta = 0)
        return (sumiuMs >= Max(normal, desconfiado ? 4000 : 2500))   ; escondida: ainda ta no minigame, espera mais
    return (sumiuMs >= (desconfiado ? Max(normal, 900) : normal))
}

; ============================================================
;  HALIBUT HARPOON (PASSO 25)
; ============================================================
; Medido no seu video (24/12). O trilho vai de 566 a 1360. Skin verde (a sua): barra verde-escura e trilho
; azul-marinho; skin padrao: barra e trilho roxos. O peixe e um risco escuro em pe (o cabo da lula).
; De tempos em tempos aparece uma bolinha com "!" em cima do trilho: e onde os arpoes vao cair. A barra
; tem que cobrir o PEIXE e o "!" ao mesmo tempo ate os arpoes acertarem. A bolinha fica ~1s na tela e os
; arpoes acertam ate ~0,6s DEPOIS dela sumir, entao o macro segura a posicao mais um pouco (HA_Segurar).
VerHalibut() {
    global
    local antX, antP, antE, antD, n, sk, k, n1, n2, x, i, px, r, g, b, l1, l2, l3, l4, nV, nA, passo, meioB, meioT
    local runS, lastB, bestS, bestE, vao, Pv, Pa, cV, cA, col, colE, colD, w, fS, lastF, fw, cands, fc, cobre, foraN, larg, melhor, c, naPonta
    antX := PeixeX, antP := PeixePerdido, antE := BarraE, antD := BarraD
    MinigameOn := false, n := TrilhoD - TrilhoE + 1
    CaixaE := -1, CaixaD := -1, CaixaAcesa := false, Acesa1 := 0, Acesa2 := 0
    l1 := Round((916 - HA_Y0) * S) * CapW, l2 := Round((922 - HA_Y0) * S) * CapW
    l3 := Round((928 - HA_Y0) * S) * CapW, l4 := Round((932 - HA_Y0) * S) * CapW

    ; ---- olhada rapida: 40 pontinhos do trilho. Tem as cores de alguma das 2 skins? ----
    n1 := 0, n2 := 0
    Loop, 40 {
        px := NumGet(CapBits + (l2 + TrilhoE + Round((A_Index - 0.5) * n / 40)) * 4, 0, "UInt")
        r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
        if (r <= 0x42 && g - r >= 6 && ((g >= b && g >= 0x18 && g <= 0x48 && r <= 0x26) || (b - g >= 9 && b >= 0x26 && b <= 0x78)))
            n1++
        else if ((Abs(r - 0x53) <= 14 && Abs(g - 0x48) <= 14 && Abs(b - 0xA0) <= 16) || (Abs(r - 0x2A) <= 14 && Abs(g - 0x26) <= 14 && Abs(b - 0x75) <= 16))
            n2++
    }
    sk := (n1 >= 26) ? 1 : (n2 >= 26) ? 2 : 0
    if (!sk) {
        HA_Limpar()
        return false
    }

    ; ---- o trilho de 2 em 2 px, em 4 alturas: barra, trilho vazio ou "outra coisa" (peixe, contorno) ----
    passo := (S >= 0.75) ? 2 : 1, vao := 60 * S
    runS := -1, lastB := -1, bestS := -1, bestE := -1, Pv := [], Pa := [], Pv[0] := 0, Pa[0] := 0, cV := 0, cA := 0
    fS := -1, lastF := -1, cands := [], col := 0, x := TrilhoE
    while (x <= TrilhoD) {
        nV := 0, nA := 0
        Loop, 4 {
            px := NumGet(CapBits + (l%A_Index% + x) * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            if (sk = 1) {
                if (g - r >= 6 && g >= b && g >= 0x18 && g <= 0x48 && r <= 0x26)
                    nV++
                else if (b - g >= 9 && g - r >= 6 && b >= 0x26 && b <= 0x78 && r <= 0x42)
                    nA++
            } else {
                if (Abs(r - 0x53) <= 14 && Abs(g - 0x48) <= 14 && Abs(b - 0xA0) <= 16)
                    nV++
                else if (Abs(r - 0x2A) <= 14 && Abs(g - 0x26) <= 14 && Abs(b - 0x75) <= 16)
                    nA++
            }
        }
        col++, cV += (nV >= 2), cA += (nA >= 2), Pv[col] := cV, Pa[col] := cA
        if (nV >= 2) {
            if (runS < 0)
                runS := x
            else if (x - lastB > vao) {
                if (lastB - runS > bestE - bestS)
                    bestS := runS, bestE := lastB
                runS := x
            }
            lastB := x
        }
        if (nV + nA <= 1) {                                     ; nem barra nem trilho em 3 das 4 alturas
            if (fS < 0)
                fS := x
            lastF := x
        } else if (fS >= 0) {
            cands.Push([(fS + lastF) / 2, lastF - fS + passo])
            fS := -1
        }
        x += passo
    }
    if (runS >= 0 && lastB - runS > bestE - bestS)
        bestS := runS, bestE := lastB

    ; ---- e minigame mesmo? barra inteirica e o resto do trilho com a cor do trilho ----
    w := bestE - bestS + passo
    if (bestS < 0 || w < 100 * S || w > 0.92 * n) {
        HA_Limpar()
        return false
    }
    colE := (bestS - TrilhoE) // passo, colD := (bestE - TrilhoE) // passo + 1
    cobre := (Pv[colD] - Pv[colE]) / (colD - colE), foraN := col - (colD - colE)
    if (cobre < 0.7 || (foraN * passo > 40 * S && (cA - (Pa[colD] - Pa[colE])) < 0.65 * foraN)) {
        HA_Limpar()
        return false
    }
    MinigameOn := true

    ; ---- largura de verdade: o peixe em cima de uma ponta esconde um pedaco da barra ----
    larg := HA_Larg.Length() ? Mediana(HA_Larg) : w
    if (HA_Larg.Length() < 5 || Abs(w - larg) <= 4 * S) {
        HA_Larg.Push(w)
        if (HA_Larg.Length() > 15)
            HA_Larg.RemoveAt(1)
    } else if (w < larg && antE >= 0) {                         ; ficou curta: confia na ponta que menos "pulou"
        if (Abs(bestS - antE) <= Abs(bestE - antD))
            bestE := Min(TrilhoD, bestS + larg - 1)
        else
            bestS := Max(TrilhoE, bestE - larg + 1)
    }
    BarraE := bestS, BarraD := bestE, BarraLarg := bestE - bestS + 1

    ; ---- o peixe: risco de 4 a 18px (o contorno da barra, colado nas pontas, nao conta) ----
    PeixeX := (antX >= 0) ? antX : (BarraE + BarraD) / 2, PeixePerdido := (antX >= 0) ? antP : 10
    melhor := ""
    for i, fc in cands {
        c := fc[1], fw := fc[2]
        if (fw < 4 * S || fw > 18 * S)
            continue
        naPonta := (c >= BarraE - 11 * S && c <= BarraE + 2 * S) || (c >= BarraD - 2 * S && c <= BarraD + 12 * S)
        if (naPonta && fw <= 10 * S)
            continue
        if (melhor = "" || Abs(c - PeixeX) < Abs(melhor - PeixeX))
            melhor := c
    }
    if (melhor != "" && (Abs(melhor - PeixeX) <= 80 * S || PeixePerdido >= 8))
        PeixeX := melhor, PeixePerdido := 0
    else
        PeixePerdido++
    HA_VerMarca(sk)
    return true
}

HA_Limpar() {
    global
    BarraE := -1, BarraD := -1, PeixeX := -1, PeixePerdido := 0, BarraLarg := 0
    if (Etapa != "MINIGAME")
        HA_Larg := [], HA_MarcaT := 0, HA_MarcaN := 0, HA_MarcaX := -1
}

; Procura a bolinha do "!" (verde na skin verde, azul na roxa) logo em cima do trilho: ~44px de diametro.
HA_VerMarca(sk) {
    global
    local x, i, y, px, r, g, b, cheio, ini, ult, dono, w, c, vao, e1, d1, ok, m
    vao := 15 * S, ini := -1, ult := -1, dono := "", x := Max(0, TrilhoE - Round(20 * S))
    m := Min(CapW - 1, TrilhoD + Round(20 * S))
    while (x <= m + 18) {
        cheio := 0
        if (x <= m)
            for i, y in HA_LinhasMarca {
                px := NumGet(CapBits + (y + x) * 4, 0, "UInt")
                r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
                if (sk = 1)
                    cheio += (g - r >= 42 && g - b >= 14 && g >= 0x48 && g <= 0xA8 && r <= 0x40)
                else
                    cheio += (b >= 90 && b - r >= 45 && b - g >= 45 && r <= 90 && g <= 90)
            }
        if (cheio >= 2) {
            if (ini < 0)
                ini := x
            ult := x
        } else if (ini >= 0 && x - ult > vao) {
            w := ult - ini + 3, c := (ini + ult) / 2
            if (w >= 26 * S && w <= 54 * S)                     ; bolinha inteira
                if (!IsObject(dono) || Abs(w - 42 * S) < Abs(dono[2] - 42 * S))
                    dono := [c, w]
            if (w >= 9 * S && w < 26 * S && HA_MarcaN >= 2 && Abs(c - HA_MarcaX) <= 26 * S)
                HA_MarcaT := Agora()                            ; meio escondida (ex.: atras da lula): ainda ta la
            ini := -1
        }
        x += 3
    }
    if (!IsObject(dono))
        return
    c := dono[1]
    ; redonda? em 3 alturas as beiradas ficam em volta do mesmo meio
    ok := 0
    for i, y in [HA_LinhasMarca[1], HA_LinhasMarca[3], HA_LinhasMarca[4]] {
        e1 := -1, d1 := -1, x := Max(0, Round(c - 30 * S))
        while (x <= Min(CapW - 1, c + 30 * S)) {
            px := NumGet(CapBits + (y + x) * 4, 0, "UInt")
            r := (px >> 16) & 0xFF, g := (px >> 8) & 0xFF, b := px & 0xFF
            if ((sk = 1) ? (g - r >= 42 && g - b >= 14 && g >= 0x48 && g <= 0xA8 && r <= 0x40) : (b >= 90 && b - r >= 45 && b - g >= 45 && r <= 90 && g <= 90)) {
                if (e1 < 0)
                    e1 := x
                d1 := x
            }
            x += 2
        }
        if (e1 >= 0 && d1 - e1 >= 12 * S && d1 - e1 <= 50 * S && Abs((e1 + d1) / 2 - c) <= 7 * S)
            ok++
    }
    if (ok < 2)
        return
    if (HA_MarcaN && Agora() - HA_MarcaT < HA_Segurar && Abs(c - HA_MarcaX) <= 14 * S)
        HA_MarcaX := (HA_MarcaN < 12) ? (HA_MarcaX * HA_MarcaN + c) / (HA_MarcaN + 1) : HA_MarcaX, HA_MarcaN++, HA_MarcaT := Agora()
    else if (HA_MarcaN >= 3 && Agora() - HA_MarcaT < 250)
        return                                                  ; ja tem um "!" firme em outro lugar: desconfia desse
    else {
        HA_MarcaX := c, HA_MarcaN := 1, HA_MarcaT := Agora()
    }
}

; Tem "!" valendo agora? (na tela, ou sumiu faz pouco e os arpoes ainda vao cair)
HA_MarcaValendo() {
    global HA_MarcaN, HA_MarcaT, HA_Segurar
    return (HA_MarcaN >= 2 && Agora() - HA_MarcaT <= HA_Segurar)
}

; Pra onde levar a barra: sem "!" = o peixe no meio. Com "!" = os dois dentro (o meio entre eles). Se nao
; couberem juntos, o peixe manda: a barra vai o maximo pro lado do "!" sem deixar ele escapar.
AlvoHalibut() {
    global
    local meia, folga, agora
    agora := Agora()
    if (HA_PxT && agora - HA_PxT >= 50) {                       ; velocidade do peixe (peixe rapido = mais folga)
        HA_PxV := HA_PxV * 0.6 + 0.4 * Min(600, Abs(PeixeX - HA_PxX) * 1000 / (agora - HA_PxT))
        HA_PxX := PeixeX, HA_PxT := agora
    } else if (!HA_PxT)
        HA_PxX := PeixeX, HA_PxT := agora, HA_PxV := 0
    if (!HA_MarcaValendo())
        return PeixeX
    meia := BarraLarg / 2, folga := Min(meia * 0.6, 26 * S + HA_PxV * 0.12)
    if (Abs(PeixeX - HA_MarcaX) <= 2 * (meia - folga))
        return (PeixeX + HA_MarcaX) / 2
    return (HA_MarcaX > PeixeX) ? PeixeX + meia - folga : PeixeX - meia + folga
}

; Olha a foto do jeito certo pra vara em uso.
VerMinigame() {
    global Vara
    if (Vara = "Black Fairy")
        return VerBF()       ; PASSO 8: a Black Fairy tem outro visual
    if (Vara = "Normal")
        return VerNormalOuAstraeus()   ; PASSO 15/24: barra branca padrao ou a dourada/roxa
    if (Vara = "Halibut")
        return VerHalibut()  ; PASSO 25: Halibut Harpoon (verde ou roxa)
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
    SJFeito := true, SJs++, HudSJT := A_TickCount   ; a Uki fica brava (PASSO 17)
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
    if (!MinigameOn) {
        EsconderMarcadores(false)               ; minigame "piscou" (efeito do parry): segura um pouquinho
        return
    }
    HudDesenhar()                               ; PASSO 17: a Uki e a barra estilizada
    ; PASSO 8: risquinho rosa em cima da faixa do Soul Judgement (onde o macro ta vendo ela)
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
        Sleep, 100
        Loop, 16 {                                     ; olha a moldura durante o clique segurado (ate ~0,9s)
            hx := SlotNaMao()
            if (hx < 0 || Abs(hx - VaraX) > 15 * S) {
                pegou := 1                             ; sumiu: o jogo ta carregando o lancamento
                break                                  ; (PASSO 19: olha mais cedo, pra dar pra soltar rapido)
            }
            Sleep, 50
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
    FO := "", Resgate := false, HA_MarcaT := 0, HA_MarcaN := 0, HA_MarcaX := -1, HA_PxT := 0   ; PASSO 25
    ParryFeito := false, SemCaixaDesde := 0, CaixaVistaN := 0, UltimaCaixaT := 0
    Ret := "", RetAlvoX := -1, FundoN := 0, Fundo := []
    Loop, % BandaLinhas * BandaNX
        Fundo[A_Index] := 0               ; ainda nao sabe o que e cenario: comeca tudo em 0
    LogBuf := "", LogT0 := Agora(), LogN++
    SJAtivo := false, SJFeito := false, SJObs := [], SJX := -1
    SemPeixeSeguidos := 0                ; o peixe mordeu: vigia volta pro zero
    AutoAdaptou()                        ; PASSO 21: o Automatico trocou de vara? avisa e lembra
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
        . "," (Ret != "" ? Ret : (Vara = "Normal" && IsObject(FO) && FO.fora) ? "FORA" : (Vara = "Halibut") ? (HA_MarcaValendo() ? "ARPAO" : "HALIBUT") : "-")
        . "," Round(BolaX) "," BolaY "," Round(Vara = "Halibut" ? HA_MarcaX : RetAlvoX)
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
    ; o risquinho do Soul Judgement (Black Fairy) continua sendo uma janelinha simples
    Gui, MSJ:New, +AlwaysOnTop -Caption +ToolWindow +E0x20 +LastFound
    Gui, MSJ:Color, FF6FB5
    WinSet, Transparent, 210
    MarcaUlt := {}
    HudCriar()                                      ; PASSO 17: o HUD da Uki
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

EsconderMarcadores(agoraMesmo := true) {
    HudEsconder(agoraMesmo)
    Esconder("MSJ")
}

; ============================================================
;  HUD DA UKI (PASSO 17) - o "marcador" em cima da barra do minigame
; ============================================================
; Uma janela transparente (o clique atravessa) logo acima da barra do minigame, desenhada com
; GDI+: a barra do macro vira uma "lamina" em degrade com estrelinhas nas pontas, e a mascote
; fica em cima do peixe: a Uki (azul-piscina e rosa) nas varas normais e na Oppressor, e a
; Kurone (gotica, violeta e vermelho, com "JUDGEMENT!") na Black Fairy. Elas mudam de cara:
;   feliz (peixe dentro da barra) / focada (peixe chegando na ponta) / assustada (peixe fora)
;   brava + "PARRY!" (na hora do parry da Oppressor ou do Soul Judgement da Black Fairy)
; O triangulinho embaixo dela aponta o pixel exato do peixe; o "v" na barra e onde o macro
; quer que a barra pare. A janela fica na faixa 806-902 da tela (1080p): FORA das linhas que o
; macro fotografa (minigame 907+, bola do 2o parry 600-800, hotbar 950+), entao nao atrapalha.
; PASSO 19: cada vara tem a sua mascote (Koharu nas normais, Uki na Oppressor, Kurone na Black
; Fairy). Ficou mais fluido: ate ~60 quadros por segundo (diminui sozinho se o PC for lento), a
; mascote desliza atras do peixe (o triangulinho continua no pixel exato), balanca de leve, da um
; "pulinho" quando muda de cara e o PARRY! aparece com um estouro. E desenha direto numa imagem do
; Windows (sem converter a cada quadro) e as imagens ja ficam prontas no tamanho certo.

; Prepara a janela e as imagens (chamado no comeco de cada rodada, depois do Calibrar).
HudCriar() {
    global
    local cx, cy, cw, ch, nome, i, r
    G_Iniciar()
    if (!IsObject(HudImgs)) {
        HudImgs := {}
        for i, nome in ["feliz", "focada", "assustada", "brava", "kurone_feliz", "kurone_focada", "kurone_assustada"
            , "kurone_brava", "koharu_feliz", "koharu_focada", "koharu_assustada", "koharu_brava", "isana_feliz", "isana_focada"
            , "isana_assustada", "isana_brava", "arpao", "aura_verde", "parry", "judgement"
            , "nota", "bolha", "aura_azul", "aura_vermelha", "aura_roxa", "aura_carmim", "aura_laranja"]
            HudImgs[nome] := G_BitmapDeBase64(HUD_ImgB64(nome))
    }
    if (IsObject(HudCache))                         ; imagens prontas de antes (o tamanho pode ter mudado)
        for nome, i in HudCache
            DllCall("gdiplus\GdipDisposeImage", "UPtr", i)
    HudCache := {}
    if (!HudHwnd)
        Gui, Hud:New, +AlwaysOnTop -Caption +ToolWindow +E0x8080020 -DPIScale +HwndHudHwnd
    if (HudG) {                                     ; tinha um de antes (outra rodada): apaga
        DllCall("gdiplus\GdipDeleteGraphics", "UPtr", HudG)
        DllCall("gdiplus\GdipDisposeImage", "UPtr", HudBmp)
        DllCall("SelectObject", "Ptr", HudDC, "Ptr", HudObm, "Ptr")
        DllCall("DeleteObject", "Ptr", HudHbm)
        HudG := 0
    }
    if (!HudDC)
        HudDC := DllCall("CreateCompatibleDC", "Ptr", 0, "Ptr")
    ClientRect(RobloxID, cx, cy, cw, ch)
    HudX := CapX, HudY := Round(cy + ch - (1080 - HUD_Y0) * S)
    HudW := CapW, HudH := Round(HUD_ALT * S)
    ; PASSO 19: imagem do Windows (32 bits, com transparencia) que o GDI+ desenha direto
    r := G_DIB(HudW, HudH, 32)
    HudHbm := r.hbm, HudBmp := r.bmp
    HudObm := DllCall("SelectObject", "Ptr", HudDC, "Ptr", HudHbm, "Ptr")
    HudG := G_Graficos(HudBmp)
    DllCall("gdiplus\GdipScaleWorldTransform", "UPtr", HudG, "Float", S, "Float", S, "Int", 0)   ; desenha em "1080p"
    HudVisivel := false, HudUltT := 0, HudChave := "", HudExpr := "feliz", HudExprT := 0
    HudVel := 0, HudUltP := -1, HudUltPT := 0, HudVistoT := 0
    HudSm := "", HudSmT := 0, HudPopT := 0, HudEstouroT := 0, HudFalta := false, HudCusto := 3
}

; Desenha o HUD com o que o macro ta vendo agora (BarraE/BarraD/PeixeX ficam em pixels da foto).
HudDesenhar() {
    global
    local agora, E, D, P, prev, w, dt, v, quer, parryT, falta, chave, g, cor, dir, k, x, x1, x2, larg, yb, hb, sk
    local pt, sz, c1, c2, b, caneta, lin, px, hbm, obm, pref, cBrava, explosao, eW, brilhoImg, auraBoa, auraBrava
    local mas, Ps, a, aB, f, bobY, bobX, esc, escE, t, t0, t1, intervalo, ph
    if (!HudG)
        return
    agora := A_TickCount
    HudVistoT := agora
    ; ate ~60 quadros/s; se desenhar estiver pesado no PC, espaca sozinho (nunca passa de 1/5 do tempo)
    intervalo := Round(HudCusto * 5), intervalo := (intervalo < 16) ? 16 : (intervalo > 40) ? 40 : intervalo
    if (agora - HudUltT < intervalo)
        return
    DllCall("QueryPerformanceCounter", "Int64*", t0)
    E := BarraE / S, D := BarraD / S, P := PeixeX / S
    prev := (Etapa = "MINIGAME") ? PrevistaLog / S : (E + D) / 2
    ; suavizacao (so no desenho): a mascote "desliza" atras do peixe e a barra para de tremer 1px
    dt := HudSmT ? agora - HudSmT : 1000
    dt := (dt > 200) ? 200 : dt
    if (!IsObject(HudSm) || !HudVisivel || dt >= 200)
        HudSm := {E: E, D: D, P: P, prev: prev}
    else {
        a := 1 - Exp(-dt / 45), aB := 1 - Exp(-dt / 22)
        HudSm.P += (P - HudSm.P) * a, HudSm.prev += (prev - HudSm.prev) * a
        HudSm.E += (E - HudSm.E) * aB, HudSm.D += (D - HudSm.D) * aB
    }
    HudSmT := agora
    E := HudSm.E, D := HudSm.D, prev := HudSm.prev, Ps := HudSm.P, w := D - E
    ; velocidade do peixe (suavizada), pra saber pra que lado vao as linhas de velocidade
    if (HudUltP >= 0 && agora > HudUltPT) {
        dt := agora - HudUltPT
        v := (P - HudUltP) * 1000 / dt
        HudVel := HudVel * 0.7 + v * 0.3
    }
    HudUltP := P, HudUltPT := agora
    ; qual carinha
    parryT := Max(UltimoParryT, HudSJT)
    if (parryT && agora - parryT < 700)
        quer := "brava"
    else if (Vara = "Halibut" && HA_MarcaValendo())
        quer := "brava"                             ; PASSO 26: tem "!": a Isana abaixa os oculos
    else if (P < E || P > D)
        quer := "assustada"
    else if (Min(P - E, D - P) < 0.18 * w)
        quer := "focada"
    else
        quer := "feliz"
    if (quer != HudExpr && (quer = "brava" || agora - HudExprT > 250)) {   ; nao fica trocando toda hora
        HudExpr := quer, HudExprT := agora
        HudPopT := agora                            ; "pulinho" de troca de cara
    }
    falta := (Vara = "Oppressor" && UltimoParryT && agora - UltimoParryT < 700)   ; mostra o "PARRY!"
        || (Vara = "Black Fairy" && HudSJT && agora - HudSJT < 700)                 ; ou o "JUDGEMENT!"
        || (Vara = "Halibut" && HA_MarcaValendo())                                  ; ou o "ARPAO!"
    if (falta && !HudFalta)
        HudEstouroT := agora                        ; o balao acabou de aparecer: estoura
    HudFalta := falta
    HudUltT := agora
    g := HudG
    DllCall("gdiplus\GdipGraphicsClear", "UPtr", g, "UInt", 0)
    mas := UI_Mascote(Vara)
    if (mas = "isana") {                            ; PASSO 26: Isana: azul-mar -> verde-mar
        c1 := 0xFF4FB8FF, c2 := 0xFF35E0A1, pref := "isana_", cBrava := 0xFF35E0A1
        explosao := "arpao", eW := 116, brilhoImg := "bolha", auraBoa := "aura_azul", auraBrava := "aura_verde"
    } else if (mas = "kurone") {                           ; Kurone: violeta -> vermelho
        c1 := 0xFF9B5CFF, c2 := 0xFFE8244F, pref := "kurone_", cBrava := 0xFFE8244F
        explosao := "judgement", eW := 160, brilhoImg := "nota", auraBoa := "aura_roxa", auraBrava := "aura_carmim"
    } else if (mas = "uki") {                       ; Uki: azul-piscina -> rosa
        c1 := 0xFF5FE3EC, c2 := 0xFFFF6FB5, pref := "", cBrava := 0xFF9B5CFF
        explosao := "parry", eW := 116, brilhoImg := "", auraBoa := "aura_azul", auraBrava := "aura_roxa"
    } else {                                        ; Koharu: laranja koi -> menta
        c1 := 0xFFFF9A52, c2 := 0xFF3FD9B0, pref := "koharu_", cBrava := 0xFFFF6A2A
        explosao := "parry", eW := 116, brilhoImg := "bolha", auraBoa := "aura_laranja", auraBrava := "aura_vermelha"
    }
    yb := 80, hb := 11, sk := 9

    ; ---- a barra do macro: "lamina" inclinada ----
    HudPoligono(g, (0x33 << 24) | (c1 & 0xFFFFFF), [E + sk - 3, yb - 3, D + sk + 3, yb - 3, D + 3, yb + hb + 3, E - 3, yb + hb + 3])   ; brilho
    b := G_PincelDegrade(E, yb, Max(w, 1), hb, (0x8C << 24) | (c1 & 0xFFFFFF), (0x99 << 24) | (c2 & 0xFFFFFF))
    HudPoligonoB(g, b, [E + sk, yb, D + sk, yb, D, yb + hb, E, yb + hb])
    G_Apagar(b)
    G_Linha(g, 0xF2FFFFFF, E + sk, yb + 0.5, D + sk, yb + 0.5, 1.6)
    Loop, 3                                         ; marquinhas a cada 1/4
    {
        x := E + w * A_Index / 4 + sk * 0.5
        G_Linha(g, 0x80FFFFFF, x + 1, yb + 3, x - 1, yb + hb - 2, 1.2)
    }
    HudEstrela(g, (0xB3 << 24) | (c1 & 0xFFFFFF), E + sk / 2, yb + hb / 2, 12)   ; pontas com estrelinha
    HudEstrela(g, 0xFFFFFFFF, E + sk / 2, yb + hb / 2, 8.5)
    HudEstrela(g, (0xB3 << 24) | (c2 & 0xFFFFFF), D + sk / 2, yb + hb / 2, 12)
    HudEstrela(g, 0xFFFFFFFF, D + sk / 2, yb + hb / 2, 8.5)
    ; onde o macro quer que a barra pare
    HudContorno(g, 0xE6FFFFFF, [prev - 6, yb - 9, prev + 6, yb - 9, prev, yb - 2], 1.4)

    ; ---- Oppressor: caixa do parry (colchetes) e o alvo do 2o parry ----
    if (CaixaE >= 0) {
        cor := CaixaAcesa ? 0xFF3DFF8A : 0xFFFFD23C
        x1 := CaixaE / S, x2 := CaixaD / S
        HudContorno(g, cor, [x1 + 8, yb - 6, x1, yb - 6, x1, yb + hb + 5, x1 + 8, yb + hb + 5], 2.2, false)
        HudContorno(g, cor, [x2 - 8, yb - 6, x2, yb - 6, x2, yb + hb + 5, x2 - 8, yb + hb + 5], 2.2, false)
    }
    if (RetAlvoX >= 0) {
        x := RetAlvoX / S
        HudPoligono(g, 0xFFFFD23C, [x, yb - 12, x + 6, yb - 6, x, yb, x - 6, yb - 6])
    }
    ; ---- Halibut: onde os arpoes vao cair (o "!") ----
    if (Vara = "Halibut" && HA_MarcaValendo()) {
        x := HA_MarcaX / S
        HudPoligono(g, 0xFF0B2B22, [x, yb - 15, x + 10, yb - 5, x, yb + 5, x - 10, yb - 5])
        HudPoligono(g, 0xFFFFD23C, [x, yb - 12, x + 7, yb - 5, x, yb + 2, x - 7, yb - 5])
        G_Linha(g, 0xFF0B2B22, x, yb - 9, x, yb - 4, 2)
        G_Linha(g, 0xFF0B2B22, x, yb - 2.4, x, yb - 0.8, 2)
    }

    ; ---- linhas de velocidade atras da Uki ----
    cor := (HudExpr = "assustada") ? 0xFFFF4D6D : (HudExpr = "brava") ? cBrava : c1
    if (Abs(HudVel) > 40) {
        dir := (HudVel > 0) ? 1 : -1                 ; (nao pode chamar "d": o AutoHotkey acharia que e o "D" da barra)
        for k, lin in [[22, 40, 1.2], [32, 66, 2.2], [42, 50, 1.4], [52, 30, 1]] {
            x2 := Ps - 32 * dir
            larg := lin[2] * Min(1.5, Abs(HudVel) / 160 + 0.4)
            x1 := x2 - larg * dir
            b := G_PincelDegrade(Min(x1, x2), lin[1] - 2, Abs(x2 - x1), 4, (dir > 0) ? (cor & 0xFFFFFF) : ((0xD9 << 24) | (cor & 0xFFFFFF)), (dir > 0) ? ((0xD9 << 24) | (cor & 0xFFFFFF)) : (cor & 0xFFFFFF))
            caneta := 0
            DllCall("gdiplus\GdipCreatePen2", "UPtr", b, "Float", lin[3], "Int", 2, "UPtr*", caneta)
            DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", caneta, "Float", x1, "Float", lin[1], "Float", x2, "Float", lin[1])
            G_Apagar(b, caneta)
        }
    }

    ; ---- a mascote ----
    ; balancinho: feliz/focada flutua devagar; assustada treme; brava fica firme
    bobY := 0, bobX := 0
    if (HudExpr = "feliz" || HudExpr = "focada")
        bobY := Sin(agora * 0.0045) * 1.6
    else if (HudExpr = "assustada")
        bobX := Sin(agora * 0.06) * 1.2
    t := agora - HudPopT                            ; pulinho quando troca de cara (fica 14% maior e volta)
    esc := (HudPopT && t < 160) ? 1 + 0.14 * (1 - t / 160) : 1
    HudImagem(g, (HudExpr = "assustada") ? "aura_vermelha" : (HudExpr = "brava") ? auraBrava : auraBoa, Ps - 46 + bobX, -10 + bobY, 92, 92)
    HudImagem(g, pref HudExpr, Ps - 34 + bobX, bobY, 68, 68, esc)
    HudPoligono(g, 0xFFFFFFFF, [P - 5, 67, P + 5, 67, P, 73])          ; aponta o pixel EXATO do peixe
    G_Linha(g, 0xCCFFFFFF, P, 73, P, yb, 1)
    if (HudExpr = "feliz") {                        ; brilhinhos (Kurone: notinhas; Koharu: bolhinhas subindo)
        if (brilhoImg = "bolha") {
            ph := Mod(agora, 1700) / 1700
            HudImagem(g, "bolha", Ps - 46, 50 - 44 * ph, 12, 12)
            ph := Mod(agora + 850, 1700) / 1700
            HudImagem(g, "bolha", Ps + 36, 54 - 40 * ph, 10, 10)
        } else if (brilhoImg != "") {
            HudImagem(g, brilhoImg, Ps - 47, 2 + bobY, 14, 14)
            HudImagem(g, brilhoImg, Ps + 36, 44 - bobY, 12, 12)
        } else {
            f := 0.75 + 0.25 * Sin(agora * 0.008)   ; estrelinhas piscando
            HudEstrela(g, 0xFFFFFFFF, Ps - 40, 10, 5 * f)
            HudEstrela(g, 0xFFFFFFFF, Ps - 32, 56, 3.5 * (1.75 - f))
            HudEstrela(g, 0xFFFFFFFF, Ps + 41, 48, 4 * f)
        }
    }
    if (falta) {                                    ; "PARRY!"/"JUDGEMENT!" do lado (vira perto da borda), com estouro
        t := agora - HudEstouroT
        escE := (t < 110) ? 0.55 + 0.55 * t / 110 : (t < 200) ? 1.1 - 0.1 * (t - 110) / 90 : 1
        x := (Ps + 36 + eW > HudW / S) ? Ps - 36 - eW : Ps + 36
        HudImagem(g, explosao, x, 2, eW, (eW > 120) ? 58 : 56, escE)
    }

    ; PASSO 21/22: o Automatico acabou de se adaptar -> rodinha dourada de 8 raios em cima da cabeca da
    ; mascote, dando o "tranco" de 1/8 de volta, + o selo "ADAPTOU!" do lado
    if (AutoAdaptouT && agora - AutoAdaptouT < 1500) {
        t := agora - AutoAdaptouT
        f := (t > 1200) ? Round(255 * (1500 - t) / 300) : 255
        HudRoda(g, Ps + bobX, 13 + bobY, 8.5, 45 * ((t < 260) ? t / 260 : 1)
            + ((t < 260) ? 0 : 3 * Sin((t - 260) * 0.03) * Exp(-(t - 260) / 250)), f)
        if (t < 1200) {
            x := (Ps + 36 + 30 > HudW / S) ? Ps - 62 : Ps + 62
            HudSelo(g, x, 16, "ADAPTOU!")
        }
    }

    ; joga na tela (primeiro a imagem, depois mostra: nunca aparece um quadro velho)
    DllCall("gdiplus\GdipFlush", "UPtr", g, "Int", 1)
    ; na Halibut o HUD sobe 58px: a bolinha do "!" fica bem onde ele costuma ficar
    VarSetCapacity(pt, 8, 0), NumPut(HudX, pt, 0, "Int"), NumPut(HudY - ((Vara = "Halibut") ? Round(58 * S) : 0), pt, 4, "Int")
    VarSetCapacity(sz, 8, 0), NumPut(HudW, sz, 0, "Int"), NumPut(HudH, sz, 4, "Int")
    VarSetCapacity(px, 8, 0)
    DllCall("UpdateLayeredWindow", "Ptr", HudHwnd, "Ptr", 0, "Ptr", &pt, "Ptr", &sz, "Ptr", HudDC, "Ptr", &px
        , "UInt", 0, "UInt*", (1 << 24) | (255 << 16), "UInt", 2)
    if (!HudVisivel) {
        HudVisivel := true
        Gui, Hud:Show, % "NA x" HudX " y" HudY - ((Vara = "Halibut") ? Round(58 * S) : 0) " w" HudW " h" HudH
    }
    DllCall("QueryPerformanceCounter", "Int64*", t1)
    HudCusto := HudCusto * 0.9 + ((t1 - t0) * 1000 / HudFreq()) * 0.1   ; quanto custa desenhar (ms, media)
}

HudFreq() {
    static f := 0
    if (!f)
        DllCall("QueryPerformanceFrequency", "Int64*", f)
    return f
}

; Esconde (se o minigame sumiu de vez; nos "piscos" do parry fica mais um pouquinho).
HudEsconder(agoraMesmo := true) {
    global HudVisivel, HudVistoT, HudChave
    if (!HudVisivel)
        return
    if (!agoraMesmo && A_TickCount - HudVistoT < 400)
        return
    HudVisivel := false, HudChave := ""
    Gui, Hud:Hide
}

; Imagem do HUD. PASSO 19: na 1a vez cada imagem e reduzida (bonito) pro tamanho final na tela e
; guardada; dai pra frente e so "carimbar" pixel a pixel (rapido e nitido). esc != 1: desenha
; maior/menor em volta do centro (pulinho e estouro do PARRY!).
HudImagem(g, nome, x, y, w, h, esc := 1) {
    global HudImgs, HudCache, S
    dw := Round(w * S), dh := Round(h * S)
    chave := nome "|" dw "|" dh
    img := HudCache[chave]
    if (!img) {
        src := HudImgs[nome]
        if (!src)
            return
        img := 0, gg := 0
        DllCall("gdiplus\GdipCreateBitmapFromScan0", "Int", dw, "Int", dh, "Int", 0, "Int", 0xE200B, "Ptr", 0, "UPtr*", img)
        DllCall("gdiplus\GdipGetImageGraphicsContext", "UPtr", img, "UPtr*", gg)
        DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", gg, "Int", 7)
        DllCall("gdiplus\GdipSetPixelOffsetMode", "UPtr", gg, "Int", 4)
        DllCall("gdiplus\GdipDrawImageRectI", "UPtr", gg, "UPtr", src, "Int", 0, "Int", 0, "Int", dw, "Int", dh)
        DllCall("gdiplus\GdipDeleteGraphics", "UPtr", gg)
        HudCache[chave] := img
    }
    if (esc = 1) {
        DllCall("gdiplus\GdipResetWorldTransform", "UPtr", g)
        DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", g, "Int", 5)       ; 1 pra 1 (sem borrar)
        DllCall("gdiplus\GdipDrawImageRectI", "UPtr", g, "UPtr", img, "Int", Round(x * S), "Int", Round(y * S), "Int", dw, "Int", dh)
        DllCall("gdiplus\GdipScaleWorldTransform", "UPtr", g, "Float", S, "Float", S, "Int", 0)
    } else {
        DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", g, "Int", 3)       ; bilinear (rapido)
        DllCall("gdiplus\GdipDrawImageRect", "UPtr", g, "UPtr", img, "Float", x + w * (1 - esc) / 2, "Float", y + h * (1 - esc) / 2
            , "Float", w * esc, "Float", h * esc)
    }
}

; Lista [x1, y1, x2, y2, ...] -> pontos pro GDI+.
HudPontos(ByRef buf, pts) {
    n := pts.Length() // 2
    VarSetCapacity(buf, n * 8, 0)
    Loop, % n * 2
        NumPut(pts[A_Index], buf, (A_Index - 1) * 4, "Float")
    return n
}

HudPoligono(g, cor, pts) {
    b := G_Pincel(cor)
    HudPoligonoB(g, b, pts)
    G_Apagar(b)
}

HudPoligonoB(g, pincel, pts) {
    n := HudPontos(buf, pts)
    DllCall("gdiplus\GdipFillPolygon", "UPtr", g, "UPtr", pincel, "Ptr", &buf, "Int", n, "Int", 0)
}

; Contorno (fechado ou so a linha).
HudContorno(g, cor, pts, larg := 1, fechado := true) {
    n := HudPontos(buf, pts)
    c := G_Caneta(cor, larg)
    if (fechado)
        DllCall("gdiplus\GdipDrawPolygon", "UPtr", g, "UPtr", c, "Ptr", &buf, "Int", n)
    else
        DllCall("gdiplus\GdipDrawLines", "UPtr", g, "UPtr", c, "Ptr", &buf, "Int", n)
    G_Apagar(0, c)
}

; Estrelinha de 4 pontas (brilho de anime).
HudEstrela(g, cor, cx, cy, r) {
    pts := []
    Loop, 8
    {
        a := -1.5707963 + (A_Index - 1) * 0.7853982
        q := Mod(A_Index, 2) ? r : r * 0.3
        pts.Push(cx + q * Cos(a), cy + q * Sin(a))
    }
    HudPoligono(g, cor, pts)
}

; PASSO 21: rodinha de 8 raios (a "roda da adaptacao"), dourada, girada "ang" graus.
HudRoda(g, cx, cy, r, ang, al := 255) {
    ouro := (al << 24) | 0xFFD23C, escuro := (Round(al * 0.85) << 24) | 0x3A2A08
    c := G_Caneta(escuro, 4.6)
    G_Circulo(g, escuro, cx, cy, r, 4.6)
    Loop, 8
    {
        a := (ang + (A_Index - 1) * 45) * 0.0174533
        DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", cx + 3 * Cos(a), "Float", cy + 3 * Sin(a)
            , "Float", cx + (r + 6) * Cos(a), "Float", cy + (r + 6) * Sin(a))
    }
    G_Apagar(0, c)
    c := G_Caneta(ouro, 2.6)
    G_Circulo(g, ouro, cx, cy, r, 2.6)
    Loop, 8
    {
        a := (ang + (A_Index - 1) * 45) * 0.0174533
        DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", cx + 3 * Cos(a), "Float", cy + 3 * Sin(a)
            , "Float", cx + (r + 5) * Cos(a), "Float", cy + (r + 5) * Sin(a))
        G_Bola(g, ouro, cx + (r + 5.5) * Cos(a), cy + (r + 5.5) * Sin(a), 2.6)
    }
    G_Apagar(0, c)
    G_Bola(g, escuro, cx, cy, 4.6)
    G_Bola(g, ouro, cx, cy, 3.2)
}

; Seloizinho de texto (fundo escuro arredondado + texto dourado).
HudSelo(g, cx, cy, txt) {
    w := G_Largura(g, txt, 9.5, "semi") + 14
    G_RR(g, 0xD91A1406, cx - w / 2, cy - 8, w, 16, 8)
    G_Borda(g, 0xFFFFD23C, cx - w / 2, cy - 8, w, 16, 8)
    G_Texto(g, txt, cx - w / 2, cy - 8, w, 16, 9.5, 0xFFFFE9A0, "semi", 1)
}


; ---- gerado por tools/ui2/gen_hud17.py (imagens do HUD: Uki, Kurone e Koharu) - nao editar na mao ----
HUD_ImgB64(nome) {
    s := ""
    if (nome = "feliz") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD++vYyl8z66+QriMU5p9Fs5/EnZoj75dn31tEAAAD1yLooWXjNyc5U2OhFuNMZZostd5UaVHgvh6pY5PIVSG+slpgpeao2l7NGx+SJl7H5yM/U1NlKV3Gt+PzOt7Tn5uX39vR29PtJxtuWiJH///8YWYZPYnlueIyOeoM+steMdHuxqK5uWGotSm1zaHewt8bX2+QVNllMaIlGlqvW1tX6t8coW4N2iKqZpbeH7PSsnKS9ws05OTrMqqrHx8cCAwOGanGQ9Pr5la8dAhoiBh5TRFamp6fvQ3fwV4wZbKNSOktSdoxm2+eUlZbSRHj+ZJUMPGYbcqg6OjouYX5DREVGR2VXWFl4TmNqfKN5h5uekZqljZPLmZTFu8Hb3Nz4OVr0o7YHKE4mJiY7o7tOXotBveNlS1i7vbzUdJIBAQIXFxccc5M1Gy8mJiY+JTggaqI0gpt/f39ky9i0tbXUJkfZnLH+RITmvbL+0L5fYWJDq75GrcBoaGhnZ2l+k6eEWm+WpcLRN1XYT4HXZoL1e5n3iKcUFhgcYX82PVtViLdSi8NhBy9oJTxqUl9hb5V9fn6DhYWIiIqBj6CRlJSiGkyuM12nSXCkdnSkrsa8vLy6vLzPPXPaVobKopzWwLjY4ej/M3vv2+Pi4uP///8WChYMEiEHH0QgDxo/AD81Gi0jGicuGCkuQ11VAFVVKipYJTpTLkFfX19e1d9lKEFyMkl/f4Fhu8uHh4menqC9IUG/aH+/wb/SGzzAwL7d3d3f3//jHkDlKUsAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACxLgKZAAABAHRSTlMA/f/+//7//v//Lv/+/v///v7+///+/v/+//7//f7//8nW///+Af7+/v7///3//v7+///9/7f////+//7/Vf+rRv///////4z+/////v+J/////wb+Xf5j//7+/f///8z+//9M/////63/aw3+/wn///8D/5v+/////2r//wVr/v////////9J/v/////0//13e6z/rP//////zP//////////uWuTVf+HBGCcsf8DBuDjCP///3b/gI///5D/oyYI//4AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAYtsiLQAACPNJREFUeNqdl4df28gSgBnZ8lr2WsWy5KoYsOOCGxiCIXRCCyUEwqUQ0nuvL8kleenJ9V7e9f56773+ZW9WEiW2c5e7+YG1q535dsqutGpo+Hr5T1Mv5RMhuR2+aljf8J3k+w1fOYgoKre7tcWm9RcvfheGZ7APbvMBpRWaHBH497c1v4iAW5cbAWA6nJgGaALYN+hpuPitovBcH0CAw9e9uBBI0K5uXxt2B255cOjpZH2D50/og6+rncjyaS2kaqdlmbR3+QAa3/A8XXpPeXYgIkKeR0tCFFOwIcvPkwhidnieKpuXEUGRoHRIM67m5uHh5mbXjNShIIci5h8/+VnDT78hlL5G6GWIjkvNKC5bWPtSB8P0Qv6H35AOzw6ARb9MO1yrgFWQq4PKWubOb3/u+Vo/bgG0y1SZqSHYnBn6h7/9b/+9V37U8KsnUtCPNLqxitjI/lGW+7//48Mvtu7fv/+VJ/py6pCDMSSTsXF4HRNsrbNleKOrefq/Udi0f2Ji/y9O1Wf8zrMPppHhEpkDzGj4Uoc5P7swqCsw9s97D+59D+U3nl/Xr+1fIeKnN8ypXTc7XKLoUg+KLmR2HEwExIB4YUY09J6lHhS9tKVuQKf6IOYnF5o3rht2zbhIOTAjuhQtxFiKhkiX9OObrjRY4khC39l61R3AwhB0488iCtWkgCiSEMVfkSgEIaqmNHdkLUjWgAFPnQ3wDLSmqLRuWELfAxIhFwJigkrICkj0sF8UAyTkTwSmk6Yfv/S3wjN1MmI6gqGHyhcCgRAJLYhonSAq60h+9IvyNBQQy0Ypk8Y90I6uVDPOPge+FLmBEEWliYCiSDjtYSKFiMg6JIRPBEklgZvMHzFwg6R88FxNVt6AjEzMbLSgBVGlyuGAqkgtaEJCkqqgWy28X0SvKNMicgb+UhPNBlhQFDEcTvhxQpGGwooaUIJ8mB4O+3l0CN3iMSpVCfslMSEqygJsqI5nEHwyCYUTYQyDp5KfTyCKqDyyJMrz6INK+DAJKSo6JibCISL7YHBb9a6JnK5ICSnM07BE0UAKUbRpEUNKSJEknF5RkKjgRIoSRsXK6QjsqPJkC0wHKxJqh0hYIlRpCfN+yU8XCKVKkS4oGk+UFpGjlA+rqCFJleA0bKmC/AuISo62tBxVSDislAk1jCJHs3p/P9V0/RPdUMlYkSjlSlgK+SXUQ3U4XpNXvNvC8y1EDavFcq5fwGpl2OJMF91ugLxMBKE/Vy6r6CJv6pHqzHoavyBBgoN8SqFDySI+7PNpf/pDwQ0ZA9zChxk/zePjnmZyNOTnUA/VHY2exzdOU0xGCMdxxdwedzz5qZHOpufSpbTXncm4velSac7Ipo1Pk3H3niRVeQ4hcqzp8e3jafJZELXoFbxe4VrcK+QP9mPTe+0a/gjeg0m3N37tWdY0gpwJ8TVVhQO9sprinNxkiRl6vajdX457V6WsC3ZLKMmomFLlXqgPIWUdzaOmftzwCsuGUSFtEfGOoJdJfQiGo6aCGiGfCILb4XCb1maDRYe3zDvmECxViBZESE04TbEU"
        s .= "V9bUoyQLDlPcWBhwmy1m6cCOVzC7kCNHVa3MpWoS2+jw8yrfwp8fsiwdIMTjgg00e/12zw1D51FR5f1VJWaLjeIIzwcLtmH2zOjoOd3ugH5udPRM1u4Ugmy18bRmsTEIE+d2N5iKI8d69KkRKzjIjkzpPcdGzAnAvd1pqtZCWDgonLPoRU1IjuTYs/TV0Tzr5UdfxZzA0EiS9bxFJ1uydcJZgVAMAYQzY8D0hXNTLKtT51g+AMbO4BV0+iRIU5sNOV9ieqNxKw59JA4QH7FyA/FRNkPpvA1pa6rZOzbEuR1nE/oFs0bgiKMD7Meqer+A3m132pDYEyFcUQdBEKI2xYwKbEYUB0AvcquQ9TUQzvQkWBCi0c7OqGAb2z/oHrsbFQpB0xOuxhMrJ/ggQIizuEfYdGCTTcGFKlhvX2Tg7eiVIqowzZqcWNWxIcE7nQ83PVyBeJchwqZHjx5F7wRXILUlBo2zIc72v+Oc0ajbMsak2h4d6NzUeeKI04ZwGtQu++IK5KUCIkxHHBYI2P5j8UQPFF5agdSs2IYBoM5lCPfiTqyDmcypnblsNrdzysqsEN35onMZ4qQwUPXKGIe0ugxxcsGdghWE/vI77777zsu6GRgIO4PcCkRNw3gV5HXIzK9CeHLMbVGWHpw48WDJYriPEX4VMp+B12uOOBF5OSnsEpyKW+kQlpas8kB8LLhGgZMjNcecQej1r4Vw6gtZB6wRR/aFlXhNBX8vDFYfLdbU2LxwXGUsKSwjBH2sYt5cnaWmwiiXgQaZFqrIk6YuFzxWKO2O+3zx3aXCGEsp3p6UzSsOUrhcc2a7Dm+lrKzJRlqbZwbBPd497w0VCkPv7XHrLB/OeS1tyFZqU2/B9WrGNtw9mumqs+KA1naqpSZT+L561nxRuEHHrkbbW8FRcZpqGu6cbTXnreNgzDM3tc/gS/b5l48YOrhtAd24nfdhpr+EzzQW9rwBxz11z7HMlblW2OI5+TZi9ubiq5D40F5EvH3SswVa55gjdc+x63H7GJPcXDe8eXJ8QyyfLWUyOfeK5DKLpWw+tmH85JvQPcdNGrhx6n1S4tle0xZh33GHL2kYuyJdXZEVSo71dhlG0uc4vg8WNS0GffU/3cahG89Gjnxh+2sRNOruBd+QxRjyQW83YiKvbS/kMaxMN4x76n/bDn6AByS9gE5EIu+zr+koxExfcjFsArS9jwO7jIKOR6YPBusRtnn6BsCXTB5p74q0tlkrffb+lTxScvn+2VlrD7S1RrrajySTPhjoq61wAwYDu/XuypG7bSvb5f7mic0/2Ix/E5vvr2yktu4jlW59N2BA1YxD+2Bvdu9dXE2rIsxu3br16uefX8XLrLBmoLX9LirDvkNVlWmEZLJ1V2TtvoXoxOaJ2Y+vXv14FhvRx4Yiu1qTSWhcW6Fthxphdx7a4HHp/OjEFfMlLFw58VFn1WAb5HdD46Gzaw/lPaWYL+Z7XOI9vljM/uuJVw3i3VKPfTD/P2gRb7jqok8UAAAAAElFTkSuQmCC"
    }
    if (nome = "focada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+vcyl8wriMU5ptFs5/H36ucnZogAAAD75dn218/Oyc71yLkoWXhU2OhFuNMZZostd5UaVHgvh6pY5PIVSG/V1Ncoeao2l7NGx+SJl7FKV3FtV2iWh4+t+Pzn5uX39vR29PuulphJxtuvpq3Ot7X///9veIyMeoYYWYZ0Z3U+stdPYnmMdXotSWyxt8XyyM+sm6XX2+QVN1oyGS5GlqvW1tUoW4NLaIl2iKrQqqqZpbeH7PS9ws05OTpPSGaHaXHHx8cCAwNVRFeQ9PppS1ump6fvQ3fwV4z2prgXBisZbKM6IjNSdoxsKpZm2+eUlZaekprSRHjIvMH+ZJUMPGYbcqg6OjouYX5NN0tDREVXWFlJXIpqfKN5h5uuOo+pi5Lb3Nz4OVryt8YHABcHKE0mJiY7o7tGKDtBveOHNIi7vbzKmpLVna3nvbEBAQIXFxccc5MmJiYgaqI0gptIJFBxOXFvR29/f39ky9iWOemKi6OuRvK0tbXUJkfVToj+RITv3OMmCyJfYWJDq75GrcBxNI5oaGhnZ2lpbpB+k6eLaI6WpcKorMS4uLvRN1XOS6nGRe3+0L4UFhgcYX8iBxs3GUg+I0I2PVtCE1hSG3BJIWRFiLlDjcZoJTxpNFJ9fn6LK7OONK2FV3GDhYWIiIqRlJSnSXCkdnS8vLzPPXPaVobacZjQesXKopzWwLjY4ej/M3voWdXziaXziev6mK30p8/i4uP///8WChYMEiEHH0QgDxo/AD8sD0A1Gi0jGicuGCkuQ11VAFVVKipbKIxaP2hfX19e1d9lKEFnKXFpL6l7K95+LeF/McJrTYhqUl5/f4Fhu8uBH2uDK3yCKp+LNdKGSn6Hh4menqC9IUG5Rt6xZnmia4esf5C0hvK5oZ+/wb/SGzzJTdjVUePUa4DFa6/YcubAq8jGovbAwL7d3d3f3//jHkDlKUvgT9j5Ydj5fZL/jt/ouP3vz/0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABenfA8AAABAHRSTlMA/f///v/+/i7///7//v///v7+///+/f/+//7+//7/ydb//v/+/wH+/v7+//3//v7//v////+3//3///7//1X+/6tG////jP7///////7//4n9//////8G/v9dY//+/v//zP7///9M//j//63///9rDf4J///4//8D/////5v+/////2r///8Fa/3+//////////9J/v////////////T/d////3usrP//zP////////////////+5a5NV/4cE/2Ccsf8DBv//CP///////////3b///////+Aj/////////+Q//////////+jJgj//v///////wAAAAAAAAAAAAAA0cpaNwAACYVJREFUeNqdl4V/28gSxzOyrLUkr8CyTLKbxFBDTImTOnEaTtM2DbQpX5mZrr22V3htj94xM/M7ZnrMzMzMjH/AG9kO1HaP5pNYWu3sd38zC1rV1b29/a2hi7Ihj9IOb9XNrntf9sG6tzgiSeq1nfr6htnHj78fhq2/G65lnWoGGjgf/PW9Nj+OgKtP1wPAqDc0CtAAsKnfVnf8PUVhu7wPAZzYuX6VM0Q7OsUWLPZdbcOqd2ez62zfRg1iRztRlEO6R9MPKQpp7xAB6h+3vbv0HrStQYSP3I4tCVGLhjeKcjvxIWaN7V1l8zQiKBLUNnnc2tg4ONjYaB2X21TkUMT8+mOfrPv4O4TSXQ9dJqLt0kY0a9nM+0vbTEwXhD/8DumwrQFY71Bom3UaMA2ytlFFjz52yadsb6vjaoB2harjVYQyZ5x++Sf/2HzTgx+p++wFKagjiTKmEXPNf7TJ8pce+ve5ZZs3b37wgloObudMhlxkzB2cZRrezSrb4Fxr4+jfs/D65vnzN3/6YG3GF22bYBQZVskUYDYavLSt2L95MaFW58Bvbvr9TR9A22n7XO2x/TH4HPSKYtfWK9uskmTVtklWZLZtCzklp3RkXDKCzRub0YKJxTUDOtgNLgc50jh31qB13EpyznHJquoek6XqiLTKH73SmoSScQHovrjW6PbhwBCU8R0JjeqyU5KIh+KvRFSCEE1XG9tiJUjMgD5bjQVwEWTiVJ41KKN2p0zIEacUojKynDLd4ZAkJ/E4Qs7RQFHHZxwZuKhGRopCMHRP7ojT6SGeVRK2DhHNLMgO1EVZ6nFKOSMRTeIaaEcplYyLbwMxTq5AiKrRkFNVZex2B5E9RDILxIM7gqwR55WmHsl5BYmLcFtVVh6HqEKK2WjCFkST8zucmio3YRPikTUVZTWxDglVUdOLKFH4UVU0c2CVqkpeb8iBHUrU41U1p+pmvXSH18GiIJTFYlSa6nXIUkhS1VUwpzKefhAV4vGGvBgGS2UHG0IU0VhkyZRlUYNGWC/xqBoKk0JeD1FE6F9ZuWp8h/JySPay1CtTbCB7KLZpkjyqR5Vl7F5VkahiR6rqRcf8IR+sqVCyGEbdeRm9PcQrE6o2eVmH7KCrCKVqmq5SdZaoTRJDKevV0EOW8+5RWFwB+QsQjexqatqlEq9XzRFqGGmGxoKFAtWDwReChkYG0kTN5b2yxyGjH7rDnqq84tMmlm0imldL51IFAUcrak7OZJrnAcIKEYRCKpfTUCJb9COVmbXVnyNugpVsXKW9gTRu9uGkI3mjwEPUAF64MeqgYdzuaTRFPQ4G/dCdq7edv3AaXApCGIZJp/bykcCLRjKWXJ5MJO18NMrbk4nEciOWNF4MRPi9AaqxDEIUV8P5y8fWIJYgWtou2O3C/ohd+NW2At7a9+/HH8G+LSDYI/tvNW8NN1OEiA0V4UCXosUZC7MoYTLsphVy9hmWCwvlOyGhoGNcU7qgNoTkgrfa9xeKoEK6IPCTDQVjYwGfCahQCOZIbQiGo8XdOiEvCLywWoBI7+rWkZ1+EQQT"
        s .= "mA0MjIyMDAT57GqBg415orsRUhVOgyvO5HRtF4kBJ8T84dbL7vrCvZe0tkZwaPjIzstae+7DUnMihuOVIrs0PcfEqxJbzzlYjW1iD/cCpPzfumy1/xz88mtjrSM4rmLrzmMi/PnrX72rdV4iBdB7GB011lExxOZko1jDsm4/cJx/ZCB2EjewEyc+35oA8I/EzGl36sRY604/x4Hfbc42llZNNhNimqWH5yCyNXzyOgDX2Klv3NkqCHfEbvgmQq468YP77ogAx/dYiq7VEDMcNMaStgMIAS78yP+4nq2Pnjoa4PmASxz7L3fN1rFTYynMqz1tMadsjXCmIDQIHHbb/MhP7xwevveWq3izmPn+LZcMD99zy1Uu4CFILwRpaClDDicwKTzc+OhvPzHc+qc/HuXNkmv37+4ZHm5+bcyFyMThMqSloWrtlCGWHgEpnLj7la9s9cPz15kF4I79c/fW1fDGD/Fe6LGUIa4LQph0ECeYwF938yu7n3/texETwkFgw792/+E/G5o5AYJpZhoyuwrCFJW4/ZwgZIXI0Q03b/huzMyI2f1DG24+s+HnSOf87qISpkpJKSe4ESDEkt7HLcwu3LK09+ixJZhiHsMDzhU79tgv8DG3L40upmdVTkqjU4a4/dlXt7yaNaNAFWAXSq9fXnhj4cLXBVNIGVI9xKAzZYhl7c+yW7agcCgOdvkYwHECChE2rrWUIYwO1dM+PQV5oKeAaeG4yeaT13MCV+h5YApSNWPr+oBaJiHM/fOyHF9qW9RTCggfZefdz0xCLBT6Kl4ZQ5DUJiEW1j2PL4cS9jc3+8MlCPDz3KxlEqIlYagC8jBEV0xBcAedoogbN4pTDMIyU5AVUXi46ojjUyaTYl7cqyNQYZEB9wwHRvFVHXP6ocsxE8Jod8e4mYnlYndPxVt0cHRBf+XRYsYYFy8Mkx8ICJMqhOBAvvhwupeqEUY7DdRteqGLsqjoy7jn+RNLIqIYWZLwYyjFxouU4hUrKZyuOrNdDifjpawpRlJfYTZw77XvfarX7+99ai8fNPNhWaEnDaWU2vhJuLySsRJXj16UaslzkGmnenxRPCjYbzVfOvhGD2JRp+0Z4PKWopuOK2dl1XlrDxgrTJn6S/Cm+fkX9hlB4MsGQePasIgpfhNe0s2wVxiwx1bzHGtKWZ6BxbYDTyJmaSoyDYn0LkXEkwdsiyGz3BRS8xw7G5ePsYhZ3glPHBia4wrHEtFoip+yVHR9IhZ2zRk68AR0LmcWGbhwan1S4tle19fDpj2cGDCMdb6ODt8UJWWW1hlGQOT2bIL1uu6C7tqfbkPQiS8pLuzvucaHjTq7QOwtMXpF6OpEjO+aHn8Yw4p2wpCt9rdt/9O4VIJ+FOHz3WB+TWfBVdSScuEtQMsNWLHO8AdxMT3dX4uw0tbdB2IgsLa9w5dpKc30iTP7wkhJhQsTE6XJ35LxdbSvDQRE6OuuHuE6DAaWBDvza69vmdrNziyYv+BDC/Bv/oIzU5tcS+fafGcQd9+hqiHevgmWxpZej7Np2oSJZcuWnX355bN4mRBmVGTar0dn2LS9YmTqIRDIrPOdt/az8xfMn3j27NlnJ/Ame16Vb10mEID6mSO0cns9LAlDS8UGsuWZ5/YJxbfOvuee2VJR2QLhJVC//eKZh/LmhEt0iedbpFl0ucp/zZGKSnyaaC4fzP8P3B63VC+9iTUAAAAASUVORK5CYII="
    }
    if (nome = "assustada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+vcyl8wriMU5ptFs5/H36ucnZoj65dkAAADOyM0pWHj1185U2OhFuNMtd5UZZov1yboaVHgwiKtY5PIVSG+XhpHV1NY2l7OKl7FGx+QneKtLV3Gslpit+Pzn5uX39vR29PtJxttxeYuMdHv///8XWYYyGTFwWGeyt8U+stfRt7UqSGvX2+Twx8oVNlgrWoN2ZnWyp64WBitMaYhGlquMeIfW1tVKYnp2iKqHaXGsnKXPqadPOE2ZpbdlS1qH7PS9ws05OTrHx8cCAwNDJjpKR2WQ9PrsuLVTdYt6hZimp6fMKFPvQ3fwV4wZbKN4N21m2+eUlZaekprSRHj+ZJULKU0MPGUbcqgnDCI5IjU6OjotYH5KKE5DREVSRVlXWFlqfKPGmpLFu8Hb3Nz4OVodc5U1GEsmJiY7o7tBveNuJ0VvKLOGa4+QjKWrN4+oiY+7vbzSS6wBAQIXFxcmJiYgaqI0gptLXotqUV1/f393k6lky9iTNuaxOaysN86zRe20tbXXnrHNopv+RIT1qLnwtsb22O5EHGtfYWJDq75GrcBoaGhnZ2lrbZOSN4+DXHWWpcK9s7nRN1XYT4H+0L4UFhgcYX86I1M2PVtFHFpIIHBOOGJUhql5EDtoJTxzLM9tR2Z9fn6QEUGSLZ6UKsOPMrePONWDhYWIiIqRlJSnSXCkdnSkrsa8vLzPPXPESOHaVobacZjZxL3Y4ej/M3vrWNz3YdT5lqvi4uP///8WChYDAB4MEiEHH0QgDxo/AD8rBUM1Gi0jGicuGCkuQ11VAFVMHIFVKipfX19e1d9sKZt7LOByMkl9MIF5Xox/f4Fhu8uZLraFPnCORsmUQeeOWoCQULqbX8yHh4menqC9IUGiL9S+Q5W3StG6WKmgVeqqZXaobc6re+u7le2/opy/wb/SGzzXUqrOUdXbVeLUa4DLZbbPevLOhuzAwL7d3d3f3//jHkDlKUv5fZLxjKb/ht7/g+P5vvIAAAAAAAAAAAAAAAAAAAAAAAAAAAABNZdKAAABAHRSTlMA/f///v/+/v8u/v7////+/v/+///+/v3+/v///v7/ydb///7/Af7///7///7////+/v3//f/+t/3///7///7///9Vq0b7/v///v6M/v7/////if3/////////Bv76Xf9j/v//zP7+/0z//////////63/aw0J/////wP+//////+b/////////2r//wVr/f////////9J/v/////////0//93//////97rKz////M/////////////7lrk/9V/4cE/2Ccsf8D/wYI////////dv//////////gI///////////////5D//////////6MmCP/+//////8AAAAAAAAAEcdwhQAACalJREFUeNqdl3V829YWx3NkWVcW27JkbhLbNcSOMUnDaRi6tkmTcrsyriuvuDJt6+uYtzfmN+btMTMzMzO/P9+RHKrtjs7HiXR1z/3e3zkXdFVR8db296pOng66lTp4s2JmxXuy91W8yRBRlA+3a0NVMw8dei8MW08XHKadchyqGA/87d02P4SACycqAWDQGxwEqAJY32OrOPSuorBd240AhmsfWuEM8k3tXC0Wuy/YsOqd2cwK29dQA9dURxRlo+ZWtY2KQuqaOIDKJ2zvLL17basR4SF3YEtCZNPwRlHuIB7ErLa9o2yeQASPBLleGrFWV/f3V1dbR6R6GTk8Yn7z0U9UfOxtQumqhE4DUX91NZp13Iz7q+sNTCfkPvg26bCtBhhyKHy9dQowBbLW84oWunHlJ21vqeMCQJ3CyyMlhHHOCH/FD/+54Zb7P1zxmUtSUEcjyphCzDb+0CbKX/jyv84t3LBhw/2X1LJ3M2MwJJMxu3+GYXg3Y9z6Z1urB/+Rgtc3zJ274VN7yzM+b1sPg8iwioYAo1H/1fVm/8bFgFqdq357yx9vuQyt1/a58mP7A/A4+OvMrq3n662iaFUXiVZk1i8KOkWnuH9E9AdadragBbILyga0twtcDrK/evaMfuuIlaSdI6JV1twGS9YQaZU+ct7aCAVjdOi6qtzoduPAEJTxdRGN1ySnKBI3j/9FIhOEqJpcXd9QgDT4odtWZgFcDvEIL83ol1C7UyJkv1MM8hKynBK/xSGKTuJ2BJ2Duqnj0444XF4mI6YQDN2d3u90uol7hYitg0Q1CpIDdfE073aKaX821IhroA6lFDOuuh24CLkOIbLKB52yLGG3W4jkJqJRIG7cESSVOM8bekTndSTCwe0lWXkCQgoxs1GDLYgqZbY4VVmqwSbELakyyqqhHSKq4g0vooTg+yXRzIIVsix6vUEHdijybq+sOmUf7eW3eB00CkJZNEalyl6HJAZFWV4Bs4rj6QFOIW5v0Ith0LzkoIOIIiqNLImnadSgEtpL3LKKwsSg100UDnqWF68az8aMFJS8NO+VeGwguXlsUyO6ZbcsSdi9LCNRxo5k2YuOmY0eWF2kZAEM+jISeruJVyK8XOOlHZKDX0F4Xk7yK2SNJnKNSPE87VXRQ5L4jYOwoAjyVyAq2VpTs1UmXq+cJrzfn6R4vbW1ldcCgdZf+1WyiidyOuOV3A4J/YhCYFdJXhFSQ9M1RPWqyXQ4Z8fRGnTh5tyYZFmOGVVIyn4qnE6rKJE2/ORMcWZtleeIj2AlHZH5Zj2J05KtiyQbQyyE/MCGGnkHL+BDPhTm3Q4K/cj7CVNpu3jhVLkUhFAUlQyfYhO6fajRzy8OpQSBDYVYQUjpi5P+xqGX9AS7VudVmqKVw8RVdfHysVVxBYiatAt2u9AaCthzi1pvs9vtAwN2wxbp9kCo1aiz+30UhUoiXFVRONCpqBHKQs3PCvZWbCYIA3q6VbjNBGApkW4YEBAxcMouZBV0xDdRJ5SHkHTALjTHWGHtwWXLFvXGEoLJaI31ppf1dqxFQLMg"
        s .= "BNLEQkXUUgiGo0Z8GiGnMAFtL4WXRlfevTIajepsyi6Eo0tXbjJKzYk2gYWdGaL5Im6lJJwqV4RKa+pW0gBch94bbeOYXz6w7Z7o0gCwO5cuu5n51ZceuCcaXaZ3cBAmW1UtTUVKElvJOGiVrqH3NQPobb3RFtx6vn1k2529UUFYFjX2s58d2XZNb28bbkrN+9BRpR1FQ2xMNh5raNoXAwbaovfGsdm3jjx+Td/SwM6lbdux9L0jj3/23mgbVsd8xmyj+ZLJZkAMs/SxDHPw4Fd/ARDPP3Z8W0NbONzW8F2A2vwXj2+7vuMgw7B9FtO1FGKEg0ZZknZgWLjyR3/Ro/lrjj+qA8vC9kf/vP3O/Kbjx64ElgF70mJM2TLhTEL4ADAMXHnsWD6f3/T8N3SjpD/2/Mfz+ehPEIKlAH8pSFXtOGRf1mx29Peb8vn4uUdyRin3yB/uzuc9zFETmd03DqmtKlk74xBLn4C5S9zw6lc+1Mb8b9hlNHMNv3pDfhN37oYEVgl9lnGI65IQKokzg2Vv3P3ajj/992gDMozojr6246f/2f0drIBAkpqCzCyBUKYSX4xhBYb75o9/t3vHSqNr/LEP7ti9e8dwC8OyTMxnKqFKlBRyghsBQizJkzCQSrXeODycdeFgsEZ4QnZ4uDlxRjjDtCbRxfAsyUlhdMYhvljq9dS/GUYQzNeuXTC0GKyzZwbOsA/6JiGlQwwaNQ6xZH4upFIMisBsTJhROCsMMDszlnEIpUHptE9OQix9CUZgJggtLeMY1MYk+iyTkJIZW9ENvGUCQqkdU4zwffeFpygdKjUBsfDQXfTKmAON6qQS2tfBQAEiXHHZZVcIExF1+OhJJWojzCmCPAShJZMQ3EE72ALFZUBcBQbbQWhqErIkBA+VHHE8ykRSjIuvLVEIIvbww7HCXWKVb5oDpXhKjjk90OmYDqHUuxpMKUJz2IyGabhrMl7TwdEJPcVHi2ljbF4oKrNKFyZGWAisypgPp3opGWG0E8D7DC90UeabvpSvI5YdvZnjbh7NxjAUs/F8xbxiJQ8nSs5s18L2SCFrir9RW2I08K21r326ORZrfnotGzDyYVmiNfqVQmoj2+HaYsZyXD2aKdWSYSBex2uR+ZGAYDfeXoKxdrGo8XVxYDIW003DlbO85Ly1C/xLDJnay/CG8fmX8/jNTcE0CPgP5zjM9BvwsmaEvcQPu2xlz7GGlMVxWGDb8xRi1oUTU5BE8zpEPLXHtgDiiw0hZc+xM3H5+OdTi9vhyT1zZrlyDdlQKMxOWjg0lG3IuWbN2fMktC+m5vtx4ZT7pMSzvaYNwfpdDKf7/Ws8TU2eSUrYKK3x+3WO2bUehjTNBV3lP93mQHsIw8jF+q73YKP2TuCaC4xmDjrbEeO5vi+Ww7BC7TDHVv7btudZ/BoOxFCEx/OM8TWdApepJezCW3x/PYMVa/yxAB7Cnu0pR1hu6+oGTtcP1DV54rWFZTt268kcUsK51rGxwqKujXua6g7oOgfdXaUjXIHBwGigPXPgptrJ3ezWeXPnfWAe/ubOu3Vyk6ttP5BpD4wCBlTM2Lwe1jWsu6kuDlMmjC1cuPD0K6+cxsuYMK0iXncTOsP6zUUjUwm6Hl/jgemWmjtv7tgLp0+/MIY3qYuqPGviug6V00do+eZKGM1BLVxsZ5978aRg7NbCyRefO1tUWQu5UajcfNX0Q3lL1sW5uIst0cK5XOO/lkRRJT7NtowfzP8PZ8THVhkTDA0AAAAASUVORK5CYII="
    }
    if (nome = "brava") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+/cyl8wriMU5ptBs5/H36+f75dkmZogAAAD51s/OyM0oWHj1yLlU2OhFuNMZZostd5UaVHgvh6pY5PIUSG+ul5nU1NgoeapGx+Q2l7OKl7FKVnCThpCt+Pzn5uX39vQvSWpvV2l29PtJxtvOuLZ2ZXP///8TNlk+stVxeIqzqK7yx84YWYbW1tXX2+RMaYlGlquOe4Wsm6Svt8ZROkx2iKqNdXuGanKZpbfLqqopWoR3hpiH7PS9ws0vFSs5OTlKY3sDAwOQ9Pr1tsZGKDtVRVdKRmWmp6fHu8fHx8fvQ3fwV4wRBCcZbKNRdYxm2+eUlZadkprSRHj+ZJXwqLcbcqg6OjpBGVdXWFlKXYppS1pqfKPUna3b3Nz4OVr+0L752ucMPWYcdZUmJiYtYX4ygps7o7tDRUVBveNrKU5oSmuTGkiuhpK7vbzKmpLRwrz4mrABAQIXFxcKKk8mJiYgaqJxLLF0Oop6U4t/f39ky9i0tbXUJkfbVbH+RITsurYPABomDCE4HUwuO1pILEZfYWJGrcB2NmVuSIpoaGhnZ2l+k6eMNOaPSW6EV3CIZYiWpcK3JUWqRO7RN1XYT4HIRtQXFhgcYX88IzhTJnFbOXtHiLhFjMZEq75oJTxrUFxhb5V9fn5zcX+PNJOQNNOQSIuDhYWIiIqBj6CRlJSnSXCkdnSkrsa8vLzPPXPHRebaVobacZjLopzY4ejsKkn/M3viWrvzh6Ti4uP///8WChYMEiEHH0QShKggDxo/AD84D0Y1Gi0jGicuGCk/KFMtQlxVAFVRH4tVKipdI51fX19DXFle1d9tBDBgHXtrLXhhJYV8LuByMkl/f4Fhu8uLP3GIVIOHh4menqC5OZy/O6CyO+u+Q6e6W+W0ZnqtY++5f5G/vL2/wb++2tfSGzzAPODXV8DUa4DEZa7JdtDLdvLDoPPVvPfAwL7XyOTd3d3f3//jHkDnW9T5fZLnnOX/zPMAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAD0zc7pAAABAHRSTlMA/f///v/+//4u//7+/////v79///+/v3///7+/v7/ydb+//////4B///+/v7+t//9//7+/v/////+///+////Vf1G///7//6M/6r+/////v+J/f////8G/2P///7/zP7////+TP7//13//////63///9rDf8J/////wP/m/7/////////9Wr///8Fa/7//v////3/////Sf7////////0//13/////3us/6z////M/////////v///7lrk1X//4cE/2Ccsf//A/8G/whe/////////3b///+Aj//////////+/5Cp////////////o/8mCP//////AAAAAAAAAAAAdvIOPAAACZ5JREFUeNqdl3V8G8cSxz2n093q7nSg0504tmRJkSU5tmXLHDMkThw7dhyGhhumNtS8JIWk7WvSJmVmfmVuHzMzMzPj32/2JEMkpTQfW3ernf3ub2b29lZlZW9v/6zokNioX62Ft8pml70v+2DZWxyRZe1Mi9FeMfvo0ffDcPR0wRnWrTVABReAf7zX4UcRcMOxcgAY8UVHACoA1vY4yo6+pygcp4cQwIkt7ZvdUamxRazB5tANDux6dza7zPEd1CA21hJV3Wj4dWOjqpLaRhGg/AnHu0vvAccKRATInTiSEM0yvFHVO0kAMSsc7yqbxxAhIUGrU0btlZW9vZWV9lGlTkOOhJhff/xTZZ94h1C6yqGDIuquqESz543eX1FHMR2Q+vA7pMOxAqDdpUp19mnANMheJ6lG8qZTn3a8rY4bAGpVSRstIuQ5o9L2m19dd+sDHyn7/EUpqKMbZUwj5tJ/tMn2V7/9n/VL1q1b98BFtRzYxFGGYjHm9s6ihnez8tY711458q807Fu3YMG6zxwozfiyYy2MIMMuUwF0UO8Vddb89EKhdvfAb2/9w60fQOt3fLF0bX8IAZd0vzW1/do6uyzb9ctkOzLrLou6Zbe8ZVQOmvW76tHM+OKSAR3oAo+LbKmcO6vXPmonCfeobNcMP2VpBiLtykevtXdDzrgQdF1eqrpDWBiCMr4ro0mG4pZl4pfwUyYaQYhuaJV1mRwkE4Q5jhIPwKXQUC0ps3oV1O5WCNnilqOSgiy3Im11ybKb+F1R90jI0vE59Zfpr5TIiCUEQ/cntrjdfuLfLOPoKNFpQ3GhLomV/G45EYwnu+u0jTef/E1RVi6/A8Rqcj9CNF2KujVNwWm3EsVPZNogftwRFJ24r6V6ZHdV+NU03FGUlScgqRIrG1U4guhK21a3rilVOIT4FV1DWVWsS0ZVkuUVbIcfFEUzBzZrmuzzRV04oSz5fZru1rysT9rqc7EoCGWxGJWu+VyKHJW3bCSY2gJID4gq8fuiPgyDlRQXG0UU0VlkKRLLogadsD7i13QUJkd9bPZmD/QsK3xqAhvblKjiYyWfIuEAxS/hmCrZr/k1RcHpNQ2JGk6kaT4lWiXdGIAVBUoWw4i3TUFvP/EpRNKqfKxLcUmbiSRpYWmzZrAEv2MkifXp6KEo5GMjsLgA8jcgOtlWVbVNIz6fliBSMBhmpIzZ2ioZpvmyGdTJQJhoiTaf4ncp6Ee8BHYX5RUhVSxbRXSfHk5kWgU+qdbyHO4NYZ4HGFNJWmhtuiaho0TW8ivKrKN8PaKxk63WpOaQkWz/FRcy2gHHJ4P0M2XU8mJ7ezjZJPldDPqhO1fuuPDBqfCoCGEYJty0h98bCoUTUjAR4gUUlKSfrRvCUiIcCsX4PSFJZxmEqJ6KCx8fR4WYg+hhp+B0XiI4WzPhy8KPmE7nyZNOp/lIOBFOtjqFS5zYHfQyFkSsKAgHOlS9mrExi+LIoHaJ0JpIohhsCqFEMJkwKYGaEFfRsVpXO6A0hCRMOpkFigWdQixm3aWcfHcsRxCcgpkgpSEYjl7t"
        s .= "NQh5GRMgcJgG4aQTa8NRoIDlEdJ0PM9zPOxqI4YXIUXhVHiqmYShbyMZ4KHZBM5clc3GY8BxHA6EWCSbfdAUwIxjdxPZphsJprooseWci9XZKvZgMxY0lY09eNWp5Vd3dsZ5pAAfv+qu5cs7OyOxbAqJzQfRUWddBSWmi03CHpb1RgD2DjR3dtbDX7516OqrIqgFIldm4K9nDyGmeWAvQMRLVxsrFS02CqFmG8SpzP67BnEXvOXsF051tgK0dmYxO784+6XP9vdjoPygzXIthtBw0Bhb2AkcZLPXc8DdfcuhHf1xgHj/9X8HuOexx+7JZrHTGbbRJVsinCmIhHNx4t7Df54/eOWhnxwR8Wgjikd+Nj9+5TdvuX6viMGZ0sUgFTV5yME4zQJ/+IXlw8OHbz8CtAVHfvf14eG7XzjM01b8YB5SU1H07OQhtkEBw+a/f/s3hq/m/nSO1piDc7c/Ojzs+e/jtNrCoC0P8VwUwoRNEARu109//8lz6x9P5SCpR/+9fMf//rgLlx6YYWYaMrsIwlhKvBFcrun0jcePv/6j6zC9QP8iP379+PHvpXHV8hGvpYQpUpLLCW4ECLGF13ATfX2tN123PRLD8TyGB0Jk+3U3rdmXnli/Jowu1LMoJ7nq5CHeSN8bfW8IQky0XrtOwdIixoSJffv2CVRIHlJcYjCYPMS28ufpvj7MS/4AYNWHPooT6Qlh10pbHsIYULzsw1OQ+yIT65GBQ6dAVA0vpNdP7LhvClK0YsuGQLJNQph7d6Q5a3x9f72n3gw199dbJC69415mEmKTYKjglTEPuvVJiI31ruLBEhG5sW/nzp1fi+fi4ld5WdskRO+GeQWQhyG5dAqCO+gkJbN9587toUkGYZkpyNIkPFx0xAmok0mhF282lkuHJ5Xy5O5iA94ZDowagEuLXugdrpkQRr8mw1nz5z+4zDVT8VoOrg7oKTxazKixdWGYtoGQkD/ngWAOtFlfTs9SVGG0YyB5qRe6qIssX8a7KhIfi4libCwewVCswYtU64qdEhwrOrOdhqeqc1lTg93GUjrAu8e555nmSKT5mT28SfNhW2p0B9VcaqufgtOFjGX49BiWVFsbBw21klG9qNoUnPSFhS8KMLFpSLUNwLXZLDcDn5xlReet3RBcSmUar8Cb9OdfKhA0cefPGZjBMykRE/wmvGLQsJcGYbej5DmWStnQAIsd+59GzPym2DQk1jwfEU/vdyyGhg1USENRga0tZQ4EFzEbWuDJ/fPmeFKZeDLZxE9ZU7I9nkl55szb/yS0bGAWXeREXYZnewOPJGt3c2IoGFwdaGwMTFGaaGt1MBgSud1rod0wPNBV+qfbPGhJYhipyOBDARzU0gFic47RLEJHC2ICDw1GUhhWsgXmOUr/tu15DvceM4IiAoFn6a/pNHgsLU0evAWoeRY7VgcjJu5Wz/WUIixzdA2BGAqtrG0MNNTkdpHx29akkNKUah0fz+0sNQ2BxtqVoZAIQ13FFS7DYGDMbGlbeb5mcq1zty1csPBDC/FvwcLbuMlva1pWtrWYY4ABFTI2rYX5mfnncTVNmzC+ZMmSE6+9dgIv48KMjoba8+gMazcVVKYcQqGG1QGYaekFCxeMv3jixIvjeJO+oCuwuiEUgvKZFVq2qRzGUlADF1rf8y+tEeg2Lax56fm+gs4aSI1B+abLZx7K6+Me0SNeaLF60ePJ/9XHCjrx23h9/mD+fzQCvkL/gULpAAAAAElFTkSuQmCC"
    }
    if (nome = "kurone_feliz") {
        s .= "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"
        s .= "TaopLAEOKITTVEejHNKhUjnNYop9ARESxX9WM5k4jEz8WDzefpGJmzjKwofLgikyVblrP+vOk1gMCwhsnxyleaTGM8BRoXkei4sL8QTlKUBAjENwLEby3Z+x5EPjdjqqcLoiIJDfoKT6vVxlF6r/xBQQhVutRNP2OGJJCC7BaR7XBLdB9hkm1TgEc4iSxswprCgBkIU0C9gAoqL4lKYbgTFINcC/cXjsW8JClqUCLIEVJYiSIrgEkqIugltYcggf17QZLSEYCbjUjuNDzeWAaB2yCJxSZNURNoewAMZKXkQWQI6gBD7BNPAYt+XYGGbcEziBjnAIi7Y8szscI7A9AEmSEQ3LxEkQpQnRMbfBnFll0+oM91ICHBBAFJJwiIy1EZLkkARJR4EMmRxAzEPEEOvIzgAsMZMVdwb5xmxC8ggsj6ZJgkG6OcTWIfgVln8AcRLZuO8MdhHP+q6BC4dBKIOYSLc5pFtYMhLFxGlB8BWk9vaqz+4uf3YFtyAOwdERYQn4JKYR2IcWZEqFqFefoaiQUBl1qgnJo4ROwLHCJ7A7MXCr8ImALC1dyASmqPHAkMyFpaXVdojDNPnudCGiweUC+Ab7kPtPnv67CckEEPXCkycXAggGXyyobA08TroQlWM6uted9CEyPph5uhR/1ilq79PMhV6vCUl230N6TKYc0skK7HV0saYKCPwiUJZ6BSPwi8jB3kzvEjSfqICotYvoOiuznSIBCT7fIS0iVlwpVDYwBdzK9MwTZ5LmGWP1BM9rcO1BWK0s5NCi1HEeE5GAUAoIwy0ghcc9a0v4oG9C9vdLp06d+o3nG3QQsxbHa6yCFtgiiCgFR2Fv6+hHaZpZJMpxEdsBxVg+dWrZCBg2Lvq1GyyYln5EdQiXo7zrJCHIQ9KbaIW0GosdJHDSNJNBKtuttkRW0JtSCBIh2cFrLOxxHkL3IgRKe4vCxt7dMfb0MgiTi5AyecJ7Bqv2GsOVaqjIOhelfg+zNSceEOKOZvtdiwvQIqqV2CKCah+CgsUa8xrSCOaIoHdls55zKJk85HhZL+heHIOJhtb4DwEVhUT3Gu3oYm35dZZR7C3Eq7NWRem5zN+vrGazq1P/UBOUtT9S9wjvs5Cvr7OfAl0do0EzFme+Uk0tcgY4QzU9XaEJ0W2OMa9SRfdMldUURimqtdLR5jHMP1fyq2k45iikaKLFL2t8Y+Dkxn8Fw6fOt6j25SIyiyDkwQa3abbG7QZSQSCJFhqN9WuglCRtg91fW280FlASXqSixu19jrpXkQHHnQ/Wry76uwojOz+fZbN4snh1/QOEdANd3e+4fLcEyuq1XRGsat5wHMM5WC4fdNhV3n+8ew0uFkt39ztzS+u7Im/Vbwwd++sQ2wID61e+Ft+qu+vSfuf50hsLTCjpNAHEbn74RN1gHlYX3ii9iPBSaRNOoei8Oa4pirbirejeGeOMft00Td28bhonjRWjzvZJ0dlOo5fvlF563ow1kW9aLwQFuBeNs/xXziCUV0Bp5STcnWRlRU8kVZVl59pzxlx6jNDXsAV520tCFa+bnk30FYXY9Sy0bu8kISeNOlHMRJbFokd0wDy+tJexWUOqR4im2zaBUz0NHMo+bHbMF3fcLYT9gCDEU1Fts90fl2oooXBByC6b/pfBpYCVQLVLv2xRptF5hdCfOIhyXgS/9B8xxjY/2nURFQAAAABJRU5ErkJggg=="
    }
    if (nome = "kurone_focada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+/klGzEMBRU1KUobEyYsIjr+/v7y6ehKOWlDNVVmNq9URHY+MFVMR1EUCyOPiY9aNJP12NaZlZirp6vMyMrW1dZwZ3FRKoxwSLBnVI6HdHj///9RFS79/f3+/v+4t7r7/PuGaLlsWmUAAABvGDTuycoUEByVJk4wGlBKJ3ZZMqVkRJaOdsWuIUryJFDq6Oro6OhbV2J3R8V3c3kEBARdSoP7+/uOGjmFanNNJ0pnSVmJVNSWlpb1496uHkLSIUzyu8mmGTu2trbZ2dl9eIKKeYWnlpmqqqoCAgI9JWw4OjlvJUp3WK14Z62MacOli+WknKWqqqqnpqbIKWzHrK333uM0DSlXUF5rN0+agdaijZOrk/HDtbfe3eD4qskXFxctAxMoKChuOWdhO5tlU1uLi4uGhoabmKHFHkTSzM/k5OQbGxs2NjZJJDpKSUpxGVB/f396enuMJ7CDXGiHcLunMYioidzJt8nFxcXc3Nz1pbseIjw2D0c5MDpdGYZaLaJOTk5WVlZbW1twGnV3K6JqN758Uc5qampubm6OHXCEMpmTYOeFhYWai+WxKrKvONazR/Kqf6q0eMmzs7O2tsi9usDUMnn/AAv5ma7/zMz/zd7g4OD///8eJiI6ER0uLi5YDzNHEBxUG3VlCx59CD5oITp6IGN1IYl/P39xTGhmZmaGG4SKIpWdKcKINK6BSmSViaCZl5mZoqC5GGKzKI+/MG67N6K8POW/R4yufb68ks2zoqa/v7+9wsHQXNPcZajFYsrBmp7Dn6PCubvBvsPVsu3Dxb7a2trkMprrQJ/0jqv/z/UAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC+G1+kAAABAHRSTlMB/P7+/v7+A/z+/uT//v3//vL//v79/f7s+f//s/5skP7O9f4v/v/9//355fj9/v8ozf7w/kL/T//////7h////v/+rbj///+SaP5T//L/7v//BbT8/////////////f9F/kv/7/+Eqv//ExgJCf9b/wV7//7/+f8OqcT//////+RiWWf//97+bZv/6f58/////wb/jw79/yy3Baa+P0L9C///////////BP8F////////r3T//////////9cEkP//////xf7//xX/////AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAApAsxQwAACcpJREFUeNqtlwV328gWgHVnJFmWbYElW5YTJ44xdkN2kzTYcJsmbdqUmbndMm27zMz4dvcxMzMz/ah3ZyRDCuedPe/dk2g00txPM3cueATh/yWBQOB/VPTbTw0K1BXxH9uz595twvmyVRByA4svvDo+/uoLiwM5/qAZwa7vnrslcERfewcAdLSvubUSk7s4/zHU5eP5i7mViFtrfMU+QWgDsPqdfisO0H7OmxiTgfEKjogZjobiGDHsVMYHagxBONcOEOeKAG0CWKVywiwvlFQDu99iA34jDMzjRyytSKkuESLplBY1HN3x20XhG4xxGT9tqKWFspkolywQrJLrhkzzeJdZEg3owLmdz13pgLhTpEQMhge5hIMioTSrxH79I7aovg4wxJLZddw0Q65bsgTRdTdvzmwyEwnEROI4t4GHARyqi+HBMEoQhbWDYZEWj3zx2rbPogXiEUQkEuamzObNrisK5upQKORu2pxxEVMmFvzwNtgSjfj6DcEHEfI5sufP28AiZUS4mc2bXFRebQoua59IJEKZTFfZNEsaQD8V7yb4nOARiV4DrWSa5a5MJpRIPMEgruCymYRCqxKJ45mMWTZL2SpVuUZyU6a7e++WZDDY3d2d2ZRk3JSop5BRNjOZ44nEKq7aBFmFVnG7uxJdOjLCTHP/zb3d15eWUHfpOsK2bLnZHSYX1CM6DurGxZur6hBzLOSJaSImkyE0mOzevzeo4opUVRRFnJYqqgjuWuoOi6nkCCWZDCJwZzwZMwVxbPVz/lTMhOkGaXLL/u6uoIoE1bMEb1UOFMkuXB8NujjUn8hzq8dEwSi/whf0cggprkkz+5eOjeCX7yNifvrMl0eW9mckHGiuQhW2mFfKhgDOwtgYYia3h1aFXHL9tWDn5MaIKEYiEfy22mhGxFRvb+/kUGfwtaTu4uDtk4gYG1twQGgHS0y4z4/1pHpuuAs0fGwiP9Qp3lcYZDqVn9gj0gX3BiqMPe8mRAvaeQTa1Uh5QpeGtndOdE4Qmn8AREwNpfJ5SnBQ50+HJL2nHKnaLP4wmv7ehtFWGNJRu7f3jK5LCJGbdeWmpjMv6fqZ3l5k6UMFjMm2s4KflfraPhqiUqoH15yXaKoGke8DSVEpP9nb25OS6NBHbX2Cnz14JvpgiExP7EptHOnsSSGEeGqeenOnM5Xq6RzZmNo1MU2GPmhOh4HPBD6cnMY5sHEjPZM9sqdH7oX0nOkZYR2cz/Tkh6jYyHa4R3kJU4bM5JGRjQjBGwZhD4jMO/zZxtQjfBAmGymP+xJoMNrAkESRSrIvhKxomjv+mCIVRcnAnanXjD5I4zMGITi09teQxmN2w3sSV0hDX61wCK0gk2CYUMynRJIayhK5n/AREiXhIJGh1d8coQ8MXUwGfcgKzN0is7c+JJiM6Ab0cQqzqkySYdmH4Fop5bc40udJtT6+wPceRA4ncSrtnq+dBZuqSdxJKhXZoAhR92VlHE8fO8EbSuUTj/Emu08lKvtIESGimFSpDcxjA8Ia0CRcDCsKEp8JsZVoYUdLdn2UNZrWsqMQ"
        s .= "LazPskaxvZkgBxWCSUmDNRzSqkhikvkUe4EeEkFIoRBFKUTXRqPNN4XoDinC3IePxamIksJN+1ZHmobDxIPg9uGNA4qirF2rMFmLmt4N7zvsPQ7jEBIO03THWyz4oF9PRmROlzlEltdDkyhK4349iwTmK3zWciSp9wMLQjQJSXK/ptyRcDktTn/L8HALlyhAtKXW63daSIRDCIfIScKMwpISAplLM4f1liOfoHU5AHCg0Tsh+8tBl2WhgEtgSQm9pIgmwaCoes7NbHKB4C+Nt68+W/qBPAzQciQN8Kur3yut00jNJoRUMYrQKEWWHXFzKHNgIqc9z8LlrM8++lcA8dk3vxRbNwqQ3XUTIPz4m4/by9p6vhzmbWk272CY4vYgJE4HVSJSK0ZlDyJZcOyNX6r6oz//+t+AWdX57tthfdcbVzGhWpIHkWnMoiJRB2mcQ2I0GUEyRnID8s3Xn9F19XfPxPieDL/+HV0X//DtFZA04MwjSRpjkA4O0TV0fpnFH0IMGP7JDV2P//vSWm9jX/oZ0W34GiINBpEYxAZN55AObyaDEUKtBoQYcKDzn5eOHfrFsOcd8Y3/eGnk0O+/r+wEgzQgFiWRQW8maJOwStVYE2QdKC0977//4y/Yvo8ZX9m+ffulfTujsK4OSUNMo2hYzya4O2E0q2cTD1IoTA3v+epoOo5mVaKMciG1x566E51qaYZYTJPvTjtQFW9n0DbEh1y7U/iXEvWMCoUo933kTR26c6gGIWiLGYWtgftJO0hiWIMrHXEfIpLRnVNTzRHjx9BU9BAGYA0S77gCWliUOKSNJdjTcLiieBD8RSBPKTvvA8GHU/iNiAdRKofhNEuzbV4AUnKwVZgFllwlzGyividaY0TrF0aJjrLX3jiYFVoPEuoFIKYCynAzIHO/Z2WJjNbmYWeXl7O1TVJGCStxPMfKMMMWQb1UsBX3tgqfCONsRrWsrNcpsX37YnWGXs/dOINx4ROoorts5VUnTg0ICE/DHG0UFl2N3W2TmKo3yhKdg6eFABjMTQK8YmCOE4TD6CjNJQr9doUYK2oZuslhDJk05TWDZXuV4XIVKLLKJUl+DdNVK1ojRC1V96sWHyAVoZJji6hl+wCGOyvM86BSwhG12pXNOtaBePyA5WSdWvXiGEJVmOc/BBQIeNVrTWs7K8tPsohiX6FOlaVCSdpR+OO64Wx2uOVPSkxi5Y9WHcrrLMbrk+ynQHvrmlox9s58uYpS5Aw0hmI7mizFvGrD8kFMkjXHxi0zOKWoVHJb68cw/1zJ78bxmCPTog2z71R4BsCTG/8VjFctzp5U3pkFu4iDHNzgJs2GnB8ABQfEYWZgYMMpVIrTJmH9UxsGBmYgjh9SYOD8A466J8HA486LG07O+ruKkp2ezrLWezJ7csOLAJoBJx90XL6cQ2Xl1DbPWZW0YVmGNZrPj1rsLu0/3nYKb2Zzlx905hY2bPMCT/mLoRF/Hd62oBBt3XveW2XbBuFB5/ncUzNsUNyqA6hev/hEzWAWVmaeyt2P8FBuEU+hcNDuV2VZnXPmNGfZWNZO27at2adtY7cxZ1TZPska22l4+GLuoXunMe8ldnUnOgWaF/odvMjLAGkZleZ2Y283ywlaLK4oLDrn75nM0dsA7+EWpHUnjlm8ajs61eZkqlezWLqd3ZTuNqpUtmNZ5osO1RBz++hKxmIFFIdSVdN1iqd6qWZQdtHZMd/rcbNQ9gOCUkeBymKzPY5WICbzgRhduvRfhI9CVgwqRz/foIzDQZlKn1KofNBzfuE/M+daUDi44aUAAAAASUVORK5CYII="
    }
    if (nome = "kurone_assustada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAAlGjH9+/oLBRU1KUobEyYsIjr+/v5DNVRLOWnx6epmNq+QiI5UQ3Y+MFVNR1EVCyRaNJPMyMqZlJhvZnHW1dbz19VRKoxwSLCppqtnVI1uWWn///9RFS64trn9/f3+/v9xFzX7/PuGaLkxGU4AAADuxMsUEByWJk1KJ3VLKEpZMqVcVmNkRJaOdsXyJFDq6Oro6OhbSoNyJ0l3R8WuIUnKubkEBASLeIP7+/ssDCh1cnuOGjmGaHbQI09nSVmJVNSWlpatHkLGqqx7eYOLdH2nGTu2trbZ2dmMKLCqqqoCAgI9JWw4OjloOVJ3WK14Z62QFUaMacOYl6Kli+WqqqqnpqbIKmf14d4vBRRXUF5sG2SagdajjJCqlZiknqOrk/HUM4Le3eD6tMYXFxcZIzsoKChOG25wOGthO5uJcLaLi4uGhobFHkTSzM/y2+jk5OQbGxs2NjZEJTxKSUp0CjlpSXF/f396enuEJ5eHMZqcOtClKrytMIS1Oc68uMHJt8nFxcXc3NzkN4vwqcwsSXdHG1RaHIZaLaJOTk5WVlZbW1tqN75iVFt8Uc5qampubm58aoN4h46NG4eEXGaTYOeFhYWai+WjJJ2jRNG4SPGqf6qgh9+zs7O2tsjaPLLbiNvQmqb/AAv5ma7/zMz/zd7g4OD///8eJiIcKEQaNlMvBkU6ER0uLi4mVH89XZcwYpNIDERHEBxbfZNIirtXl7xWotVlCx5hKIV6KaB/P39mZmZ/ye6UH3SVKneXLMqVMLqJU4GfjKGZl5mZoqCIq7q/MG62N7KwZM6gj6CvlMKzoqa/v7+9wsGs7f+z9P/NJ4rHPcHXU6LBmp7CubvBvsPfwuTa2trC/P7iLYDqbbXzkKz+pr7sx77qxPoAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADNtuKuAAABAHRSTlMB/vz+/v7+A/7+/OT+//79//L9/v79/+z5/v/+s/7+bJD+zvX+L//8//n/5f74/f8ozf//8P7/Qv9P//7///7/+4f//////q24/5Jo/lP/8v//7v//BbT8//7///////////3/Rf9L///v/4Sq/xP/GAkJ/1v//wV7//D///n//Q6pxP//////5GJZZ97//m2b/////f58/////wb/jw7///8stwWmvj9C/////Qv///////////////8EBf////////+vdP///////9cEkP///////8X+/xX/////////AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAasnPKwAACjZJREFUeNqtlwV340gSgNXVakVWZEuyZI6dOKbY44DjCUyYaZhph5lnlpmZmXlvd4+ZmZmZf8tVt+TYszPz7u27q5dYaqnrU3V1gSRJ/y9pamr6HxW944cGNS0r4j8ez55/vQHnyVZJyg2sfeL5ycnnn1g7kBMXGhH89/Xzd0oC0dPWDgDtbavuvBiTu3bpPViW95auzV2MuHOVp9gjSa0A9rAzbIcA2s67hnEZmKzgjKDuGCiOHsRBZXKgxpCk820AIaEI0CqBnS1GrOKarKrj8Bt8wi+lgSV8iG0UKDUZIcyktGDg7PZfrZW+zhk34KN1NbumaEWKWRskOxuNNlvWiU4rK+vQjrZdyN3YDiGnQIns8/cK8ftkQmlCC/7ih3xRPe2gy1mr84RlNUejWVuSo9FNmzLrrUgEMYEQ2jZwF4BDTdnf60fxofBjr1+mhZ2ff3bbR9EDoQAiIhFrfWbTpmhUlqyVzc3N0fWbMlHEFIkNP7gbYowGPP264IUA+SRZ98dtYJMiIqKZTeujqLzSkqL8+GAk0pzJdBYtK2sADFP5gwSP49vJ6LNgZC2r2JnJNEciD3JIVIpyS5qbV0QiJzIZq2hlE2WqCo34+kxX11Vb4j5fV1dXZn2cc5OymURG0cpkTkQiK4RqA2QFeiXa1RnpNJHh55r7X72q6+SGDai74STCtmx5tctPrlF3mjipCxdvrViGWBPNrlgWYjIZQn3xrv1X+VRckarKsoxmqbKK4M4NXX45GS9RkskgAnfGlQlLkidWPuqZYkWsqI/Gt+zv6vSpSFBdT4ijKoAyGcL1UV8Up3qGPLpyQpb04nNiQTc3IyVq0cz+DcdL+OTLiJyeO/OV0ob9GYYTrRWowhfzXFGXwFkzMYGYse3NK5qj5OQLvo6xakCWA4EAPlutH0pysru7e2ykw/dC3Izi5O1jiJiYWOOA1Aa2HIk+PtGX7Lstuob6j0+lRzrkywqHzCXTU+tkuiZ6GypMPB6NyDa0iQyMlQPFKZONbO+Y6pgiNH0FiJwcSabTlOCkjh+PMLOvGCjHeP5hNv2lFbMtP2Kidnf3GdNkCFEadZWGQ0eameaZ7m5kmSN5zMnWs5JXlXpa3x2hLNmHa04zmqxBlMtAkpSlx7q7+5KMjrzb2iN51UNUordHyNzUULJa6uhLIoS4aq5646AjmezrKFWTO+emyMjbjeWw6SNN74zNoQ18XqlvrE9x9cilkL4zfSV+iX0sPTf2DirWqx3uUZphyVC4HClVEYInHMIvEEUMxLVq8ogYHPmszNK4L011RivoTJYpUzwh5KJD48CbQ750n8x03JnlntEDKSoLCMGptb+61C/zEzGiP/oikWkKemqNQ2oBhfj8hGI9JYzVlRm5nPAZCt38zV6VKNDibY7UA7opx30e5CLMB0XhdwXk6V9/Jh4wdegRFO5VhcT9igeRZUapOCWMejxWG+MNvM8hM3/9tD+OprS5sXYWYlSN47ZRVuCTAkTdY/D5VHlMobThhBl7VKLiQwqMPv2b+0hcpTHgEdskrQKD4WJ4U2DC"
        s .= "EjKthfP9emJveEd+etYwZqfzWnhvQu/Ph7Vpwi2RP06/8GWZ+OLMgFUC0qIxOc4DiGKnwQgJsD1aODw9mEiMTms7wkL4aHAaT/aygAgfeoSnQVxmmnDtK+0p6vcTF4LbhxAVguNDlHvBCaNR4f4E2clH4/2gcghO4w+Uid9PU+2v8OSDYTMe4FGIa+cQDMzR0pDz/eO7S4SoYdCC6lDiZ9fvLmVJaZYHP48VYbUSiJvDwJMQXULiIpQpcSHEUchTAH++6aZjMsE+ND6UANBuvulYFk0jLoQIiBIn3Cm8KCGQhzQPWBdCrpHvwNeAl777taw61N9P5M04+uni4jH1Gvc+TmQ80QgugRcljJICugSTouwGNy6Hqv6f47OLt9zyQGJodJRcfxIhvsWXHri+RN3l4NQyZhE6pcCrI24O9fs4O+VGFsZJIuXcck5L0K++vKjH+vtj+uK/tUF67OXvOKkE4Y7lgZfidvv8FLcHISGKWSBTO0gVF8L2QeLW27Om+YnbF3X+mqQv3n6/aZq33pqAfcyFKDRoU5movTQkIEEaDyAZM7kG0WH0xZ8MDZlPvfmMDZoG9jO/Q2T5zRdHsWTUIClAywNxGuSQdgExDQx+heefgOz91hv3m0TTdvdzS/p3v7HbNIPw7b0uRCRPDAxTQNpdS3oDhNp1CNEhXL3ntqHv3fv7de5r37rfHvjc8Xv/Xg2DTuoQm5JAr2sJ+sSvUjXYABkEbc/Gew4c2H5dzIWkrvvbgQP3bNyjweAyJAVBg6JjXZ/g7vjRra5PXEg+nx+tbrwuOYjvlFqYuzaZ3lgdfSucn22E2FxT7E4bYFhQbR59QzzI6D/z/9D6dT3ErfgXh0BI14OHDt17qGYJQV/Ma3wNIk7agMl+A25sD3kQmYxr+bwGl8ihc4c0ZxkSar8RDL/MBKSVF9jNcLiiuRB8IyB5jYurGvP8ghfOQR6fEXAhWuUwbMYoFWGPCUjJwRZpAXhxZVjZZHMd5q73+Nl0etA71SC8zsTb7jxYkFoOEuomIJYCynHzoIi4x/RkuCBPcUd1bKy6o0YZJ7zFiVKswDxfBHVLwVbc2zK8L01yi2pV2axRQtXt26uhGsNcrt1owaT0PpQxXLaKrhOiOjRJj8AMrTcWUw26momNGxPuWVA1622JzsAjUhPoPEyaRMfAGidJhzFQGlsU0d3Hz866RukX9TIMk8OYMikqegav9irH5SpQ4J2LMa+Hmaodru1u2FZN0bW8CawAlRxfRK3aN6HbeWNeApUSgaj1rkTCsfuDwX7bSTi17iUwhKqwJF4ENGhyu9eqljbelh/iGcWfQp2yaFVsOv+HwVHsHLNvaUEm2lnZoaLPYr4+xF8F2lpW1Zqx+82Xq2gFwUBnaDHHUFjQ7Tp8h4NMMZwYekcXlIJWyW1d/gzzvivF2SR+5ii0EIOF1ypie/HLTbwF468htrny2gLECjjJwQ1u0KzLhQHQcEII5gcGVp9GpRBtED4+vXpgYB5C+CANBi5c4VP3FOjYZp5cfWrB3RMdJTE3l+BH98rCqdVPAhg6nLrS5/INOVTWTm9z40JL6bat2+Pp9LjNz1Le5W2n8WQhd8OVvrml1dvc3NX+pBvEW4e7LSjEGLzDvattWy1d6Xs+9/A8nxSylwHUXP7xiIaoVNr8w7nLEa7OrcWvUDgYG1YVRZ1xZgxnn77P2ByLxYzY5pi+S5/Ry3yfFIPvNNx1be7qS81YcrNWPYdBge6FYQd/lH1YpRVUmtmFo128PhnBkKbx7Fy6xJijdwPcgVuQMp0QVvFyzDGpMaNQs5zA1u3sonSXXqZKLJjgsehQAzF3H72YsbYCmkOpapgmxa96VnMo/zH5Z747Em6h/AWCUkeDytpGfxytQFAREzG7TPZfRMxCVhAqRz9Vp0zCQYWyDylUOegGv/QfRz18MahtFj0AAAAASUVORK5CYII="
    }
    if (nome = "kurone_brava") {
        s .= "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"
        s .= "0BXF88bnO+Oq5VuCHFQIp0UdtnBIiypKaRZT7AFGSIxcHO3sjKNcqtiV0Xhcvehd5NfxzrhFYix8+Fg0RRJV7trX2nM0GiU+BJdPiomXQMXx8VFWhEfjCFSxo7IOvCMiBIdxCIlGaa79Nbb5YNhIx2ROZzGAzzxUV+e1SoLXcpUhEpXr83Hse+w5YcHGAjiWNoaBbUJ0CUnzuKbEh8i6B5aybRshQz4GEjq70i3wdNmHEA6R04Q5hSUlBLKQZgHrT8e2v0qUyoun7yTEYgyL1CrfOV1DqG0H08FlY1sBp8CSEkZJCV2Cm6LuBzfbvB6pqTD9wpN3koM4h/hBghZ965tflIkn+9PBoXXcReiUEsuOuDiUBTCRc35k4epoCtmFBrxw5MsKmQCYIGF0y7fvfbImKxpbHR54OWZ3OEpxeRCSpAMKkaiToLIPESva+NY/Q8W4915vHL9atPFdf4S3jciPt45rPxV9iEwTDpWIMkCTHJKg6RiScSc3IA6Mbj2yyzBOH9nlO3bXkRdF4/NHto6CswbJAVoeS9MEg7RziKFj8Mts/yFEQ8iv7jS2VX4dQLwfnjaMid8iRGMQkUEs0A0OafctGYgR6qxDiKaqM7+8x4jCqxM+RPv+/YYEvzurqtwnAcShJDbgW4I+iSpUSTRBJtTp+cLfvvGbvz+R9CHJJ/76g1f/UZifVifWIDmMHoqO9X2CqxNFt/o+4ZDxkZGRnxR6v351nIc7/ly8ujy1PHOic2SmGeIwTb46bUAV7M6ib0gAOfuvkX9OWzP2O8yKTgaBnD0zf+LEiX+PBxCCvphV2Rx4nLSBKEV1uLs9GUAkMjQ9MjKtwsdEHek8MW2vQZLtd4MelUQOaWUJ9gKcrKo+BL8I5BE1Ps32nRqQ/L4aV0fwHTEfolZPwgWWZlv9DUjJ8RZhAVhyFTGzSeJQ3Fe3DlaSVkWbOWj5qPgQYY/5OFgQWo4T6m9ATAWU4WZB5nGP21MkQ4EJ3vMjy8vLV+3AoCHCShzPsTLMsklQPxXsx7Wtw0fCJLPIT8clYjQo2uLy8qLWYBik5KdwZsGk8BHUMVz286qTpBqEhMdhia4XFkMJUknSsoJgSSjGelmiS/C4EAKNhUmIVwzMcYJwEgOluUQRbePiaBtqGYbJSdwyOcprBsv2CsMVq1BilUsUgxpmKE68QYg7ihFULT5ALEG1yCbRyPYhUHlhXgWFEo5o1C7Ps51LyeQlx/bsRvXiGEIVWOUfAiqE/Oq1paWNleVH2Y5ib6F2nZcscb7z9xMznjcz/gc1IfLyVbcpr7O4Xx9lnwJtLVsaxdg/8xWraokz0BmqZeuymBjl1YaVjoQo67aFS6ZxSkmtFvevHcOCcyXvTeIxR6YlCxbeqPKFwZMb/wrGX50vUfWNBbBKOMjGBW7SXJfb+kHFAUmY7e/ffh6VkrRJ2PX57f39s5DEF6nQf9stjrrnQMPjznPbzy0Eq4rirax4rPXvLJzb/hyArsG5Wx2XrxVRWT1/wA9WNac5juYM5fNDDuvlgtsHzmNnoXjtVmduYfsBf+Opb2s6CebhLwsK0Sfe8p+qB7YLtzrPFx+bZYOSzhqAGms/AVHXmIfV2ceKNyPcUdyJp1A4bg0rsqws2Uu6XdEq+gXLsnTrgqUd0pa0OlsnWWcrDQ/eVbzjk2as+vtNmWb1G3vDbP/LFcyMMiotHcKrQyyt6ImkqrLdufoJY049BPAWLkHOsJOYxeuWbVB9SaZG3cPSbR+i9JBWp7KV8Fgs2lRHzEOnNjJ2VkG1KVV0w6B4qhcbDmU/Bjvm+1fcLZR9QFBqq1Dd2eyPU1VIyHwg7i5D/C/CRyErAdVTn1unTMJxmYqfUqh83A9+4T+mxmJPqdD5jwAAAABJRU5ErkJggg=="
    }
    if (nome = "koharu_feliz") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+fRRxKXnaTbzh0fVVyz5l1H56+P9tm+NOhrtdDs2o4f2x7H+pFv02NH6qWZo1baRRyjPZjSxVy3///+tSCT45dsAAABsJw5IuZriWi/te0LNt7H91LKtlpJ4MhfVczwyh3GKWUjUysf4ycxcGAKVZlSyZjeUdG9ymYr/w3kwlHrHmYj8xon3+fk3tJSoeWiqPBeuSBuxhHHNpZTLy8vp6uprSFFjza925cWTho6yqKfvmmdKpo6NOyTQe0T+0pj8+/oXFhUyGC94OShzVFiTUzOoakq4eE2q5dTMrKlTOUlHl4J4ZGzT1NIkJCQ4NzZLS0tKiXZiHAJ3WGSQQR6ni47DSiLT8+v2p7f0u679/Pz///9W0a+KKwqXlZX3uIoIBwZOeGiQe4GZtrDPhEra29r3lK38ucb59vQWAigXFxchBR04JDZDknuKrKS3opmnpqbUw7zW1dXN6+P0iKMeAho3NzdDKjxNv6CKSVmG89K/v7+suLWt2s/+4a7///8Xc14YeGUWkXkmCig2mIBeXl5YV1Z/AAB6RDVyeG2LbW2ShWmc5dGqnKCmpab0q4vx6OgUg20pO0EqSlkqeGc9w6NeOSRbSThOS0tTQlBJZGlhBy9mLjFtPkB/X19xjodlj4Rit56MVmefkpqVrIaiGkyuM12+cT66glegoJ66u7zWXULYZITXco3Cm6rSvLzf4OD/YRrpaEbk19H72eTq5twUEAwdIyAXIT0cRD4XSEEWWk0hIR4uLi42NjYkVV4sw55FHg5aIxBZIg5MJBZCMx9WPjRcRS5TUFBbWGBLZV9BcV1qKg9xLBZjJxF/PwB/Pz9zTmBraWZwdVZze3tuoJRhuaBp+MqSf1aIhoaZmZmP2cmuTUivUUqgb2eyaYajfoi+k3+2kZGgnp6qqqqqpqa6urq9xMnFRx7ElH3asp7f38/S0tLf5ej+Vw/ze57lgj7/rsHmzs7v5+fi6Or//38AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABdm+VeAAABAHRSTlMA/P7//v7//v/+//7///7///7+/gL//y3+/v7//v/+//7+/fz//v3+/v///v//1v/+/v3+/6zV//////////7//01O//7//v////7////6SlVb/v7///7/////cI3//o7/RP7//f/C//8z/xD///79/pP/uf///wj/////BP3//7P//////wliAv7//v///6v/Gv////////9i//////8I3+X//////////4ya/////wvA//8T/xo/Xv////9MCyr//49Paf/9nwtf////MFFzBAT/bf8f/////5YF/////////weJA0W68f///xBstP////8VIX4CAAAAAAAAAAAAQJz+EgAACeNJREFUeNqdl3V8G0cWx/W0pF1JK++uJa20K5YspZZtgWM7xiRmTGwnpqvD1DA3TS8pcwPl9soMV7rSMTMzMzPD3/dmJDsypG36/LGG3nznN29md2cslvNaefnL1UGNd+Yq4JIVF1958W2WcssF27stK6CLd6qZjACCWSvDJe+AUm75r6k62egfYkNBTcvpfdU//u0FQ7zvP7M/6QwHQchr4YpbUykovyAp5RbvR9cfAhA05z8zsplkUwAw9CPLBUG8w0ux18F8NBRWdT0RXhvNm1ix9Ivet0u43rsaEbEKPTEaUrqSaF1KaDQRSsURs9p7/duT8RsAU0noSo/LZruIms3m6unSEwrKec77dqKx8hB4oolQj4t2njEsuHpCiagHDq18q8iUW4brYL+ut9lKALMgW5uu74e64bei3ACQSmg4D5fLtphpCVyoG96cMgwQTWxFZ5fSVlVVtXy5zWULBALLl1dVEQSCt45GAYbfBLFrVR1EdRfx7ZG6aWfMU1ggcMUVpN5l4/Uo1K3adT7Gw95tUKHzW7tVtVtj1W6cEjUn/cWQOKuuWG5Dyi2wzfvweYLqfQ6CiWTGhLOuoJZMPsMXGHwB4iTFqkCg6qKtiSAc8C4ell2rQdZzbQIEHJB3kl685nI6XazTSX553kXSZlTzTEKG1bsWF7IUAyK9clb4uxQMYwfWGU600ZRYKEkTJ8tXLXeJUVi6uJT7wEx8Vn3FAS6OdmCdSlJxoh5S4HWFMnjWiWU2YcJ95xGi6CdkWTA7k6Qnz7Mir4RxaFJS3QpLUpZvw7JTuWlxKasgNpp8NtOTDLk1dOdZXtN4VcEUzdmlaslCbWgrQthEDDYusuXWQ4WIavmwm13LU3fRYFmljUJYMRxWSMryOtUpVsDvP45v0Hmz2Qa6RvwVlV3LFoSwCKF1fFJhaW0bHw4R2NZNm7YIsRXztayEg4k2IkTEngbPGmwIhbA4JfxlRQQqKs+2IVoJ8+zIsmX2TU3wrnmUb0NeZ+nQ+B9mw7QPy6oKqVTXUh7WsqKB3HBLWdnlvs+Z8ykHIIoaWCIEIYahiSoOqnSQMqt3aJrKKUaYVUVWEg1p77JlDWUjoglzZoQL3LGWlYgQA6NocHr9mlRjsKlJkQw2V9HUmBqsFyVsV6nY70w3oJQeRYbXys9RvHWguw1JJSuiiQbX4QBqHoUxOEUoZCVD1XG2qiip111eVuZ7VorCxeeklHur5YQmSTiIelOnot3kcNSmg2lTlhVJDTk8ZvpX6VpFNcR8qkNFKVKFvezyljY+1wf/OUfZCAdHNYkTjeZM359Go7Xd3T35fKa7+8+KqtcGursz+XxPiHF3yXI60xwWGabrKwM/JOErlbIRzFE3gyuZdgTy+YDjrAPfSQHUo4fSgakpRwD/lPGOKcdUwJFm3W7GPdpThVsvZ8LLJdvE1N0oRE075li6ozYwk+/Qawt1qhTi3LpahXtArcAFmgMROVajfnKxW0B2TNGMLNfWmgoO0IeVtRrG3q1zNldxPiXT0UOKIWlpWfZ4BA/FeIRCRo439re3"
        s .= "H+s0PfF+WYAxzZDEUEh1bUBILlZ9bomrY+tCqmRojSBgV9Lbg6uKGUH2mMeu7b/jjj3t7U2Dm7F6M0JUXVRZAtGC8O+SJRZVSZK4W8BDKSCbpkyBENvT3gQnb7/6w3uu7RzEz84tHDqqBMJLrJrBw8+MkvcBbkhsW0M64tFoc/vu3XuCpABr2u/HvdZyzVUfOnZsDSmT0SQxLNmaJVYqiewMhKn3FDoerT8d7D+6GTwgt79nE0Luv+aaj3xptwmCp54pQlwuhHThUzgznTqPKDEMI3XEEAKNR8mxRujc3QSCPNZ09U+Exp2fqLm6KSjjoaODOuLsEWJISgkEY0LblNMgkMERgSL29KMwGLrrk3fu3PnBmttPYC2cVqjjWlVqXgCJFSDcIM4gSGSTDsGjJCPfNX3ntTsbT0VMonKQOw/EMgNhmIdwTWQTF5c+uaZAaJumB3a2v354k0zUPUTdGJFAGIPpWgQitQZBluO45YTCy4BQ9lf+YGDJye+NxeMyBFulGYirmTHU6Ozq4HSGxMIIXL0c3zG5Iy4LBQS1myPWx5YMTk5NxeV6bkYJQyBcxew+oYHFFs3NMMpL8e2TRybJjqUzkomYxi8P/nLyyL+2T72kMIxbK0BsLELG4I1zbzaBQERs4h7fcWT7P1BKAeIopIL8+vbtR47EH+cYVURXVWSkDQZj5Pqqfz0LOQStKuNGY5if/WLH5GRxOoVFopGRJ3dsj4/9lCl4cSJjbCDbRb7y3Jv6vaBwqshxIse8erwvHqcQYWZKJI/hjvcdfxW7oxejKQzrQu2lrwLyFeXcbj9HpDx/HFeHjt+/JrV5c2pNPy0g5fjzRAjnp2IwrgxX+lLCY2NwncJxVArjJk8QkRB84Kmnn37qgWBhYp5v4QhECHrpCmMzGCkXhNdmGZduxGMSafUjhENKcW3HXnjxxRfGijumHkOBED+6jYdacaPhSghXlny+vH+rzWKrn8SMQ0p/rNBTDgaLyxTrLza5qZ+uMsXZzEL+Z/m8m+hw03HQlXuwsSimKKPxQY7hCloJhRPdjMrgh/Qvs5AbLZ8W/X4/J9IJ4wic399a3yjPIOTG+lZspi0c9fIji+FKPzs3Wr4ujo9nxcIY/mwWfXDcis7BJ8xYzHxisDOFRazLZqmDO9Sazbl1d7YPbiv5Fn/1a5/5lGmSufi5dalMa3YcnTdsSGeinZ3Rn6c9MglmtjWTWocO/j9GPU2dIpfrKv3+zey3sXV+/3ioD4Smm++9J9TqkOlXkDxFcmvonntvbhKgLzTu5/QhGArmGDEGb5QIsdz4jW9+gZzKxaxycMtIpNJuvy4SWVJikch1dntlZGTLQSW7Dk/UQ/tz2fyCoxI5UtdBRTQ2UFnjI2afZ7SypnIgFk3hzQn3ZhRwjyw8QQ5XA4wQ7xocdG9LpMVag8CaGitm96I8QrePANSt/B1eJYQ5US05/p15xG4lhAFf2bJlZd8/2YsYa+/Jx0jJN0A4VvsjZ1ZeugIysUWv7HgbXrn+USRUUgKx3gk4fBgmemmBcLDR/uj6D3i/i5pXzD/Hzt6Gl0RaGspmbaKsF6AXk1lraIkswavt8Kq/XrKQcSm9De/b6yOORYy1bMJqPXXKap3AbAFBWnx79yFmo2XhDdl7AGBLxDc9bS2x3t65acGmp30RxBxYcENetQ2GRuzWeXa4oZA2HJ7fYh8Zgm2r5jJwh6AM62VzHH0NEzPZiQbfnKbLrL7IFqhbXRoPvIXuq8Recx3vfrK5WONrfvLueQNYrZX78Fb6sdIX7ImrWuwL7FZmoJAZYG5d2Npy1QlYT7v/H+zZ2B5Z7+IjAAAAAElFTkSuQmCC"
    }
    if (nome = "koharu_focada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+fRRxKXnaTbzh0fVVyz5l1H9tm+NOhrtdDs2o4f36eT+pFuRRyjx2NBo1bb6qWbPZjSsRyWxVy33yLL///8AAABIuZprJw7iWi/45dnte0LMuLJ4MhfTyscyh3LVczyKWEj+1q9cGAKVZlSTdXCyZjexl5DQpZKKPCWremduR1H/w3kvlHo2tJR0mYqUUzT8xon3+fm0paY3JTZlzbCqPBeuSBvLy8vT09Lp6uozGC925cWr5NXvmmfzy8lLpY14Y2uVhozQe0TJmYn+0pj8+/oXFhVKiXdxWGK3eE6thXQYAytJl4FyVFfJrabU8+skJCQ4NzYyeGhLS0tiHAJ3OiqQQR6NqaXDSiP1t4zuua79/Pz///9X0rGKKwqXlZWXt7EIBwZTOEdsi4WsbEili4yntrTPhEra29rN6uP59vQXFxdURlJNamRDknuQe4KWlZWnpqbUw7zW1dXzmar2p7cWhW4Vk3goCyM3NzdQemhNv6B7QzKKa2yX5dCG89KpnKC6oZi/v7/7uMT+4a7///8PABcaV1YXdF4mNUc2mIA3xKJDKj1eXl5YV1Z/AABzPUF3dW1nuaOShWmmpaap2czx6OgaZVkJfGclBR4pND0xW1QuWWIjbGUswp5eOSRbSThOS0tmLjF/X19wgXlxjodktJ2VrIa+cT66glegoJ66u7y8wsTAiHDXsZ7SvLzf4OD/YRr9qofk19Hq5twUEAwfGjsdIyAYNEcbnIMfpIkhIR4uLi4mIUE2NjYlQEIqYVhFHg5aIxBZIg5MJBZJKlJCMx9WPjRcRS5bTWpTUFBPXl5PX2BBcV1T4LZqKg9xLBZjJxF/PwB/Pz9nSG1raWZ4boVwdVZze3tk4rxn8saSf1aIhoaZmZmRx72gb2ejZ4Gmf4e2kZGgnp6qqqqqpqa6urqqvcDFRx7ElH3cv8Hf38/S0tLf5ej+Vw/lgj7zi6bmzs7v5+fi6Or//38AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAdQFc8AAABAHRSTlMA/P7//v7///7//v7//v7///7//v8CLf7+/v///v/9/v79//79/v7+//7+///+///+/9b////+/az71f//////////////TU7+///+/////v9KVf9b/v7//v///3CN//6O/UT/9v/+/f/C/zMQ///+//+T/7n//////wj+//7+/////gT//7P/////////CWIC/////6v/Gv////////////9i/wj/3/////+Mmvj//wvA//8TGj//Xv///0wL/yr//49Paf///Z8L/1//////MFFzBAT/bf//H////5YF/////weJA0W6/////xBstP///xUhfgIAAAAAAAAAAAAAqnonHwAACgNJREFUeNqdl3V820gWx/0ssGRZiiU5tmxLhjjGbFInTuw6aThtw0kbaNLcpoxb5t1u222v7TIzM9/CLRwzMzMzM/x/b+Q4daC723ufjyWN3pvv/ObNWDNjsVzUystfrYurrCNXCVesuPz85fdayi2XbO+2rIA065BTKQEEPSHBFf8HpdzyH1120OGXAvm4qua0obqf/faSIe733X0m5gjFQehTQ5V3RaNQfklSyi3uj6w/BCCojn+kJD1GRwEg/1PLJUHco0ux1sG+sBGSNS0SWhPu0/HF0i+73ynhFvdqRAQqtciYIaZjaGnRGIsY0VbErHbf8s5k/AZAFyOa2Ou02S4zzWZz9qa1iIhyXnS/k2ysPAS+cMTodZqVi4YFZ68RCfvg0Mq3y0y5ZbQRzmhap60EMAuydWraGWgcfTvKrQDRiIr9cDpti5kawYG69a0powDhyHYMdoqdtbW1y5fbnLaKiorly2trCQLB28fCAKNvgdi1qhHCmpPE9vJbzMr4bMIqKs6dI++dNlYLQ+OqXRdjPOXeAZUau32LLG9RaXkLdsk0h3nFlDhqzy23IeUk7HA/dZGkul+EeCSW0uF1Z1yNxZ5nCwy2AHGQYm1FRe1l2yNxOOBePC27VoOk5ToFqHBBn4PUYlWnw+GkHQ5yZVknubegmucjEqzetbiQpZgQ/rXXhb/z8RBWoB2hSKd5J2bEzJuDZmuXO7kwLF1cyhOgRz4rv+YCJ2NWoB1iTHSgHlJgNdFksLQDy3REhycuIkTUtkmSoA/GSE2WpTlWDGHTpCQrIk3uNNuJZYd4YnEpqyAwFnsh1RszFBXDWZpVVVYW8Y7mSMtqrPDW2I4QOhKAjYtMufVQyaFaNqTQa1gznPPTtNhpQmguFBLJnWY1UydXCb//OH5B5/VmB2gqiRdleg1dEEIjxHzHxkTafNvJhgwC2378+AYhsGK+lpVwMNJJhHBY08/SftpAITR2Ca80h0BRZulORIshlu5etsx+PAPvmkf5HvRptNk0/kJ0yKxD07JIXsprTB6+pTk/ckNtZWXXeD6vz6ccgDBqoIkQhPh5lZOxUXGclGltXFVlRvSHaJmjec7P7122rKGsm9NhTo9wgMfX0DwR4scs+mWtqj3aEc9kRN5P5yozHdH2Ko5Hv2yK/cF0A0rpFSV4o/wCxd0ImuLnZTIiKueXx11gmk+k/IzoKzzyyMbeyhwv33hNWZnnBT4Ml1+QUu6ukyIqz2Mj8olBUdXEvlckrOeTRF42XOADQUokZT/XFx2XUQpfaS+7pq2TzQ3Bvy9QNsLBMZVnOH9LauhPY+FEXzop9iZckkuUjS6f5Er0ikmDUtKS1JVqCXEUlf7awE9I+kqlbAR9TKFwJLtcFX0pF1oilebELS8bRldFYovIpVMJcXJ8yjVV4eqiFYVSxnprcerldHi1ZJromoJC5C6sX0EgeF2bSqdPJFyul8UUEZXUEqajS+YNRtHkWpwDciUO0BwIx9Aqxk0lJIJ4JaFLPteUWc/nm0okTmADQ+hJqJh7RWNszpn+lHRHM0Sc"
        s .= "Hl2SJG2SQD+5qampvicAyHNJrft21zfV7477WjdJAmxV/TxnGLJzLUJygboLQ1wXWGfIvF/twHHY15NpurJ+94NYUQef5NNvxtINDzY1Zdr3ST7YhxBZ42SaQNQ4/KtkiDmZ53nmJC487YNXbtqzE+68/6Gm+gAuy003fzUAP7//vvorB9tx2TnJYKBMICxPyync/BSVvBdwQqKvBwShp3735v0Aw8eOXdfUDtBTv3kzTjb7sfvqb+4RBOghrfFciLe18DRfktkihKryCaBfm1mC1fLXffhofZMkPbBv2x7cqzz8oaOfeEAHwVdFzUCcToSk8V9Y7E6jj+MpiuLHUb/UIWw7ulP4Un+w5pMdPl9HPn99s/D9/kdqHoniNA6Mm4HYe4T4ebEEgjkxfeJpEFD7xLGaj/X3X/foiPm3eenoozf093/wppE8/gFOi2bgGplvWQAJFCBMOybFB9uqre/vb/pDGUKwlA9OI2Ti1IiELbQzF4FYihCKuh0DBWgd+frD134XGp42dQkj0yPXfk645zh6pNvNMIojEMpPpReB8EncLuLC8bTnR8ENp4I6IQqw3/7j7onmgbjPB/EkX4Q4Wyi/HJ4dHexOniu0wFQJra1T0tBX2qyekQ5TCKb6oYE7n+2OtrZKQhVTVEIRCFM5O0/MxKJHVSgqmZGOnD089ec79uzZT75FEumPFN3T/qvDrYdbM0mKUtQCxEYjZCu8eeHLJhAIhy6mp/XwkX/if8QcGHBJM98439kjRw4TITKHoTJH8Wv9lD83VPfrWcghSMqUgoYN/VI6exbTAjN9MU0QhKnWI9JW4idRDEf515LpIp2/8KV+D4iMzDEMh12u0klqhWLtWQqu0zg0DImiVJGinai99FNAVlFGUbwMkcJUIWImo7MXnC+CRLKqKIzXFIN5pZjSjxJuG+PrRIYpSFGqih3J9Jw+3ZMpdqlKKQjBKE2kbH6Kz8XhjVnGVRtxm0S8XoQwJZTA1q2BEgY6OS+GTRpJnGg4EsL5kuXL/bdEFr1ekjMGKZsCMM8Cm2ZcihmnydRMb2Yh/7V8QSE6FLMdDGWe7BBKEULHkwzFFLQSCsMplEzhQvqXWchtlk9zXq+X4cwOYwuM15us6pCKCKmjKolu08OYUV5kUUzpsnOb5Vvc5GSWK7ThzWYxBtutHGzfrwcC+v72wSgW8V02awYoRjKbUzQlOwT3lqzF3/jmZz6l66QvXmZdNJXMTmLw2rVdqfDgYPgXuAaSZGaTqeg6DPD+MezLDHJMLl26/hXn29Z1Xu+kMQRC5o7HHzOSLgm35rhi4PyXksZjj9+REWDImPQyWh7y8RzFBeDNEiGW2779nS+SXTmXFQ9u6A5W2+03BoNLSiwYvNFurw52bzgoZtfhjjp/JpftW7BVIlvqRqgMBwaqazzE7PPMfFlTPRAIR/HkhHMzDDhHFu4gR+sAukl0DTa6ty3YZq1BYE2NFR/3ojxCt3cDNK78HR4lhDlZLdn+3f2M3UoIA56yZcvK7rynGTHW5nueJSXPAOFY7c/cvfKqFZAKLHpkx9PwyvWbkVBtEog1D8POnTDcbBYIB532zes/4P4hal4xfx87expeEmxrKJu14bJmgGa8zVpDW3AJHm1HV/31ioWMq8zT8MReDwmcwVjLhq3WU6es1mF8LCCIx7N3AjEbLQtPyO4DABuCnulpa4k1N8+9F2x62hNEzIEFJ+RVOyDfbbfOs50NhXvDzvkee3cedqyay8AZgjKsV88J9DQMFx+HGzxzXFdbPcEN0Li6NB94Cp2oxlpzA296rmXmjafluZvmNWC1Vk/gqfSjpR/Ybde32RfYXdRA4WGAumuht+36bbDerP4/jJ3hY76CXvoAAAAASUVORK5CYII="
    }
    if (nome = "koharu_assustada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUAAAD9+fVRxKXnaTbzh0fVVyz5l1H9tm81pIiNOhrudDv+pFv46uTx2M+RRyj6qWZo1bbPZjSxVy3///+tRyQAAAD2x7FHuZprJw3iWi/te0LQuLD+1LN4MhcyiHLVczzUycf249iLWEeTc3Cyl4+WZlNcGAIzGTA2tJRky66yZjc3JzctlHpqSFP/w3mvRxv3+flMpY10mYmoeWj8xokXBCt15cSMOyaqPBeuhXTImYnLy8vp6upxU1iTUzTRe0XQpJPvmmdTOkmWho6p5dTU1dP+0pj8+/oXFhWzqafJrKfR9OxJiHZImIR2OSi4eEzyyMomCyckJCQ4NzZLS0t5WmJwdXBqiYOQQR6NlpP0uI39/Pz///9jHAKKKwqMam6XlZWOq6WWt7CkiYmxt7fDSSPVw7sIBwYNd2Na0rF7Y2ypakapnKDPhEra29r59vQXFxcWlHk4mIFKa2JDknuK8tOnpqbW1dXuuacpJUQ3NzcueGxCKDlRemlNv6BwJkZyPUBvhH26oZi/v7/EKl7M7OP2qbX5s8H+4a7///8XQz0WinQ9w6JeXl5YV1Z/AAB6RDaShWmQqY6mpabYsZ7xmKr1q4zx6OgKUkUQa1ocdV4YooMvMz0lOU40R0hTIxReOSRbSThOS0tEUlRGZF1Z47p5EDtmLjF/X19xjodiqplsuaaQEUGQfYSWl6We4s++cT66glegoJ66u7yn2cvSvLzJusPf4OD/YRrk19Hq5twUEAwSGjcdIyAWRkIeZGUWnIE0FEAhIR4uLi42NjY3V1I/UGM/joNFHg5aIxBZIg5LLFVCMx9WPjRcRS5TUFBdb4NXwJ9qKg9xLBZjJxF/PwB/Pz9pTmBraWZwdVZze3tpqqBguJ9p9siSflSIhoaZmZmgb2e2kZGgnp6qqqqqpqa6urq6tcG9xMnFRx7GjXPDknzf38/S0tLf5ej+Vw/lgj7xjqfmzs731+vv5+fi6Or//38AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADDhsNzAAABAHRSTlMA/P7//v7///7+///+/v7///7+Av8t//7+/v/+///+/vz//f7+/f7////+//7///7W///+/////v7+/6zV//7////////7/01O//7//v/+////SlVb///4////cI3+/v6O/f3+/f//RP///////8IzEP////7/k7n//wj///7//////gT//////7P///8JYgL+//+r////Gv////////////9i//////8I3///////////jJr/C//A/xMaP/9e/////0wLKv///49Paf/9nwtf//8wUXMEBP9t/x//////lgX/B4kDRbr/8f///xBstP///xX/IX4CAAAAAAAAAAAAOrlO9wAAChNJREFUeNqdl3V8G0cWx/W0IO1qd+VdC1ZarViyJVuVXVm25JghidlODEmujpPYcTgNQ9O0Ta5JykzXXpkZru21PWZmZmbGv+/NyiBD2ubeJ9Hs23nznd+8Ge/MmEzntdLS16qiCmtLx+DSVZdce8ndplLTBdt7TaugibXJmYwAgtYiwqX/B6XU9B9NttHh3wc7o4qSVrurfv7rC4Y4P3T76aQtEAUhrwRit0YiUHpBUkpNzk9uOgogKLa/Z0QtSUcAoPNnpguCOIdXYKvpfFgPyKoaD6wL5zV8seJrzndLuNG5FhHBmBof16WmJFqTpI/H9cggYtY6b3x3Mn4FoElxVRqwWywXGWax2Aea1LiEcl5xvptsrD4KoXBcH7AbjWcNHfuAHg+H4Ojqd8pMqWm4AU6rarOlCDAHsjSr6mloGH4nyk0AkbiC47DbLcuZEseJuuntKcMA4fgeDLZLzTU1NStXWuwWn8+3cmVNDUEgeM94GGD4bRD71jRAWLWT2AF+l9EYnw2Yz3fNNeS93cKqYWhYs+98jKeceyGmsnt2yfIuhZZ34ZAMsxm/mBJbzTUrLUiZgL3Op86TVOcrEI0nMxrcZY8qyeRLbIHBFiA24tb4fDUX7YlH4Yhz+bTsWwuimm4WwOeCvI20YhW7zWanbTbyy7J2UraimpfiIqzdt7yQFZgQ/o27hL/x0QA2oG2BeLNREtOTRmGj2ZqVdi4MK5aX8gho8QflN1xgZ4wGtE1KSjbUQxxWlQwGS9vQp+MaPHIeIZI6JYqC1pgkLVmW5lgpgF0TT3ZINClpthl9m3TL8lLWQHA8+XJmIKk7FAxnaVZRWFnCEs3WJCvJwlt9D0LoeBC2LbPkNkGMQ7VswEGvY41wzkvTUrMBoblAQCIlzaqGTi4Gv/00fkEXjWYvqAqJl2R6HV0QQiPEeMcmJdp428wGdALbc/LkFiG4arGW1TAdbyZCOGzpZWkvraMQGoeEvzSHQElm6WZESwGW7q2ttZ7sgvcsonwf8iptdI3/A3TAaEPTskReyusMHr6lOS9yA9UlJYfdX9YWU45AGDXQRAhCvF6Fk7FTqZ/4tNqvKDIjeQO0zNE85+UP1dYmSno5DRaMCCe4fx3NEyFezKJXVlM7I+27u7sk3kunI13tkZ0pjsd62RD7gx0JlDIgifBm6TzF2QCqw8vLZEYUzsv0Twv4ZRZdIYnyMpIWIg7yZBVHK3O8fOBwSYn7ZT4Ml8xLKXVWiXGF57ET+ZZGSblFBPGOfCycFyVK1l35cCyviZLs5fKRfhml8DFryeHqZjbdDf+ep2yD6XGFZzhva6b7T+PhO/K7mmKZFpfokmS9XhRdLZldTTrlaBLF+kxrgKOopt6+n5L0FUvZBtq4g8KZrHf5/pj33TVQf8wn+lyuFlWvx8KFzjHJ0b8BH131tOSg0l/fbMGll9bgtaJloqkOFCLXY0MMFH1aNKq5fPX9LQYDvTskvcV3DCvr5WadSX92oAbXgBzDCVoA4RhaaXH5JkZCvvrGirKyy0c01zGCaBkh3oMRn29kAoem"
        s .= "YO4dKmOxz4ynaDiqLnl5BRMw2DYdGSqrqHg/tpwMISRSNlTwJrQ2MQSTipfndF22b0BIOlg1P8VVwY26zHuV5yHY2F5R1hYUntn+vusqhqIQmhyqmBK2bN/+0YqyivZUEJ5HiKxyMk0gShT+WTTFnMzzPDMB0N52ecVmXBiV1yOlTBQrysbQs16//bqKy9vaASYYDJQJhOVpOYOHn1klHwRckFg3AgK0lT0whc38H7/+nkeHopNDD9yGXt/+/fc8WtaG1SOkN54L8JZWnuaLMjsLoVIhEBq/d7Ia4HfZE9btY22RSNupA3g6GfpY+fZTqUYBQilqBmK3I6QJ/wpnh9MQ4niKovj+IAghGLsv0V6Wvb98/3oIhWD9/sQLx7PHy+8bg5AAwX4jEEePEC8vFUEwJ0adtBsEAcas1mw2e/wGhKC3vrL8w9lsWbl1jHi7JSNwncy3LoEECxBmp9HMaj6ezb7e4+8iXlfljvuHsi+A1UDuZM4DMc1CKOoqEXOn+R8/kf3Sv3pOiKSZeOLxz2U/MQh+DavEq4wwiiMQyks1LQPh6/C4GBJHzbV9zx52n8JW+O9U+U+qf9SRGMUNBXbX8bMQeyvllcNzs4PD6eQKPTApARetdvCZxDcOfEYrQEIHqxOJ6seig0hJMbNKKAJhYnPrxEgs1igOiqrrEs8Onu0ePXhwNIgfoxAZnjj62MHR7jvFs2JXHUU5lALEQiNkEt6a/7IJBMJhFdM4eOexfwioB4i5CgV6586dvZMIkTkMlTmK3+ClvOnuql/OQY5CnUw50ChKmhAHB0MhWGTCOfGcMClRhSiGo7wbyHIRr53/Un8AJEbmGIbDIV/1uiAKglBou3v3DAO1CRpODUOiKEWiaDtqL/4UkF2UcTg8DJHCpOYZkSeeiMxTSFYdDsZjiMG8UkzxRwmPjdGNEsMUpDhSMwgQr7z66ivF2QGlHAUhGKVKlMVL8ekovDnHuGwbHpNIrQchzDylk0A65xlYyXkwbKtehwsNZ0K4tmj7cv61JYe1HpIzBiltwULLkeeeGyk8BdtmqhxGnCpTM6OZg/zX9BUH0eEw+sFQ5sl2Q4wYiRijEdqfZCimoJVQGM5ByRRupH+eg9xs+gLn8XgYzhgw9sB4PHWp9tlkgNieqsNqo4YxojzIopjibedm07e5rVtzXKEPTy6HMdhvrHHn+qlgcGr9zsYIuvgulzMCHHpdLu1QHbluuLtoL/7mt774eU0jY/EwGyOZutxWDN6woT4TbmwM/6I+JJJk5uoykY0Y4PlDONTVyDHppuL9b3a9TW70eLbq3SB0jT78kF6HW5gPty7cJUCs0x96eLRLgG59q4dRO6Ezmqa4ILxVJMR083e++1VyKudy0vSWXn+l1XrA77+4yPz+A1Zrpb93y7SU24gn6s7T6Vx+yVGJHKkbIBYO9lWWu4lZF5nxsryyLxiO4M0J12YYcI0sPUEOVwH0kuhy7PRQtb/aXI7A8nIzPh5CeYRu7QVoWP0bvEoIC7JadPy7/WmrmRD63CW1tSXPvtqBGHPHqz8mnruPcMzWp29ffdkqyASXvbLjbXj1pjEkVBoEYh09cOYM9HQYDuFgpXVs00ecP0TNqxafY+duwxf7qxMlc9ZT0gHQgcWcJar9F+PVdnjNXy5dyrjMuA1vPuQmgTMYc0mP2fzii2ZzDz4WEKTGfQh36hXbTEtvyM4jAFv87h07zEXW0bGwLNiOHW4/Yo4suSGv2QudvVbzIjuTKJSJM4trrL2dsHfNQgauEJRhvmJBoDvRM/vYk3AvqLrC7PZvgYa1xfnAW+jmSmy1MPCG21pn3rhbb7thUQdmc+VmvJV+qvgDO3VvtXWJ3Ur1FR76qFuX1lbfOwWbjOb/A5Ut7bNTi5jiAAAAAElFTkSuQmCC"
    }
    if (nome = "koharu_brava") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEXq2tra3d7/OFP+Vw/+ZXvlgj7//3/f5egAAAD9+fRRxKXnaTbzh0fVVyz5l1GNOhr9tm/tdDs2o4f46+T+pFuRRyn2yLJo1bb6qWb12dHPZjStSCWxVy3////45doAAABsJw5HuZriWi/te0LMuLPUycZ4MhfVczywl5L91a+KWUgziHJ2ZGxcGAFmy6+WZ1SyZjf/w3n2ycswlHpsSFKMPCaoeWf8xon3+fk2tJR0mYm1qabTpJGTUzSWdGyqPBeuSBvp6upTOklLpo63eFDJmYnS1NLvmmdOeWx25MSuhHLQe0TLy8v+0pj8+/oXFhUvFSuUho2q5dQYAihyVFaRQh6snKEkJCQ4NzZLS0tKiXZImIFiHALDSiPTw7zT8+v0t4z9/Pz///92OStyWGaKKwqHbHKXlZXQhEnGraXvua8uKjgxeG2Ztq/U1tXa29r4pbf59vQHBgVEJztKaGJDkntd0bKTGkiKrKStbkioiounpqbQ6+P1mKr3ucQZGRk3NzcwR1VNv6CG89K6oZi/v7/+4a7///8SaVkVkXonCyI0Ylg2mIAwwZs7xKNeXl5YV1Z/AAB8QjF0dGuLeYeShWmmpaant7W5x8qq2Mzzq43x6OgXKCUUV1McdV4MfWcShnAvK0EmOjwqO0dEK0BeOSRbSTheRVRmLjFxK0ltPkB/X19ngndxjodlj4RpuKKFQkufkpqVrIae4s++cT66glegoJ66u7zVmqbSvLzf4OD/YRroZ0Dyh6Tk19Hw2+Pq5twdBBsUEAwdPDsZNUgfoogcsY8vDw8wHkMhIR4uLi42NjYiVl42XGY3ZGxFHg5aIxBZIg5MJBZCMx9WPjRcRS5OS0tWR2VTUFBFVldEY1pBcV1d4LptBDBqKg9xLBZjJxF/PwB/Pz93Uj9raWZwdVZze3t8qqBguJ948NKVDRyKP2CBT2CCVGOSf1aIhoaZmZmPxbqf3c2mTEGqVFOgb2eoaIK2kZGgnp6qqqqqpqa7u7vFRx7TQlXEk3zf389o7lzhAAABAHRSTlMbdf7///8CtAD8/v/+/v/+///+/v/+/////v7//gL/Lf7+/v/+/f/+/v/9/v/+//3+//3+//7+/9b//////v7+/dX/////+//+//7/q/9NTv////////9KVVv+//7//v//cI3+//7+jv/+/////bjC/zND///+///9//6T////EQj////+BP+z/////////wliAv////+r/Pr//xpT//////////////////8I/9/l/////////4ya/wvA////E/wa/z//////EP9MCyr///+PT2n//Z8LYv9f//////8wUXMEBPxt/x////+F/////5YF/////v//B4kDRbr/u/8Qwy7nUgAACjtJREFUeNqVlwdcG0cWh8lVPW3TarVCu1pJK2lVkQQRSEBEER1DbDo23QkYg7vjXmMnvvTee++9l0u93nvvvffeL/dmBEKAySXvZ2t2Zt58839vht2ZItOK5nK9WBXWeFu2FHauOfP8M282uVbwLFoZ8j7TGqjlbWo6LYFk1CiwcyXKm0BcplMM1cZGbwi0hjUtq89W/f4fbxvi+eB1J8psoTBIHVqo9Nq6OnCtIKVoBRGeT2zcBiBptnenFaOMrQOA1t+Z3hbEM3Q6jhrviAZDqq7HQwPRDgMbTv+6561CLvesQ0SgVI+PBuXaMrRaOTgaD9YlEbPOc/lbgnj+DmDIcV1udlgsp1KzWBzNtXpcRjnPef4/xGXq2gbuaDzY7KCD5w0rjuZgPOqGbV3LMlO0lDHUACd0vdNSAMiDLJ26fgIahpZSliq5AqAurmEcDoflZKbFcaGuWEJZAhkCiMZn0Nkhd1ZWVq5ebXFYIpHI6tWVlQSB4JnRKMDQmyg5e20DRHUH8W0WD9DB+Exhkch555F2h4XXo9Cw9uyVIA97tkOpzs8cUNUDGqsewJCo2egvpsRWed5qC1KmYbvn4ZNDXJ7nIBwvSxtwkyOslZU9w+cYfA5iI9XKSKTy1Jl4GA55XCeFnL0OFD3bKUHEDh02MorXHDabg7XZyC/PO0jZhmqeiSuw7mMng7g8p2NCxJdukt4phkM4gLWF4p20JBYso4WN5StXO4QobCuQUqDkq2DEv6i+ZAcHRwewNrlMtqEeUuF1mTJ41oZ1Nj7+2i9PooQIkfXrFUUy+svISJ5nBV4O4dSkpjpllpQs34l128CP3vWfBSkLStZCYLTs2XRzWdCpoTvP8prGqzKWaLZaVSvLtQZnEDKjvyN5S37LLUA2QqmAavmQkx3gqbvgZ1m5k0JYIRSSScnyOtUp/Bn+9Sl8gy6CuHCP6Brxl1V2gM0JYRFC2/gymaWtnXwoSGAz7e1bpcCaOS15JV0wHu8kQgQc6edZPxtEISyGhL+sgEBZ5dlORMshnh3+xSprewbOyFHykB9Dh87SqfF/iA3RMSyryqRRHaA8bGUFP3JDTcXF53q/ZMxR8pBDEEUNLBGCEL9fE1ScVJ4kdVaf1DSVk/0hVhVYUfCLe1atShQPCwbQiOYhuMCTA6xIhPgxi35Or4jV9YQzGVn0s9nSTE9drEIQsV+lYn+yN4FSmmUFXnW5FiANoDv9okpWRBP8qpyU3PhqBrfM+DmZPirIU3WMVhVE9ZJzi4u9z4pRONOUh7g8VUpcE0WcRL2qX9b0UjsOdLvdOFIN2vFJQojqFzrqJlWUIpZai89t6uSzs1Bkcs0rOQvGRzWRE/xt6dn/jkY7agU5XWNXFLusBlsULGvScpBx1ipKS7otJDBM7bdGfkvSR6QsQIxRJ4Mr2WKPdHTYI/aaZlmQD9TU6MGWyKYWUmmWxyY32bGrhXU6GedocyVuvawBL+Zz0gWG7kQhaos9bzh5qvaqGru9I1jbjEVKr6HtLaoY5Jy6Wol7QC3FBVoEEThWo37KPMe4ifyu"
        s .= "r7G7I/ZNV7XQnkiNhrl36pzFMRdPQTh6UPaLGibA7Qa3goNIbiXCi5AkUygm2A0HNb8oBIOqYz1CsoGqhSWuCmwIqqJf6wE3TONJIFzR2BgzQJIkRcEvYqyxsT+sQDiG3dcgRNUFlSUQLQxFBUssqKIoctO4nJlGo/+iOzdv7u6OuRED7thFm0ltymjMoMxpDh1VAuFFVk3DzryS9wNuSOybwtPA/dPd3YPwh9svuOuiKQKZ+kAP3HjHBR/q7p6+fxxgiswmCiHR0iayImZ2KYSpwG0V3rX5G7hFrRfeenc3fsON7uOHAZouvOCuXbswUHcFMwdxOBBSC2fkw2lwCyLDMOJkACRobGyX4LXjH7l99z0xgNg9u1sBjl94x8WNjdgZmKSOGD1C/KJcAMGc0D55EAMIBLYkbvha35aPtgcCeFQJtHtviPV9unpLIIDBDcrUcUAV25ZBAjkIF6Op3HLph/v6PntpO5AatFff2td3/LItNM0xbgWIaR7CMA8pGLa73fyZvo9LiUdQPv575NItfX2BP7ZL5O/wIerGCATC+Jnak0DE1CBuNeVgU+LOa2AkgwScPFP+7bunpJ+FcSNCOCXOQxxtjF+N5lcHw2kVcjNwFVIyueno1YlEsfebEuSs3VuceDy26WgyKVVw80oYAuFK8/uEJhZ7NCfDpDLJHZuOvBDbfXHMQIgbwwNl98W7Yy8cSR5JDqYYxqnlIBYWIQfh9YU3m0QgAnZxv0m+suMVRTECVIRdIVmBgKHs2HHkiPJrjlEFdFUFRlzvZ/zZ2aq/5SHbIKUyTjSG+dNfk0ePkr+YOcvFJCk7kjuUg9hPvTiB8a8n20U5f+Ft/zzInCpwnMAxLz9h4LvMTUKZywl530puJakYT7yMw9GL0WSGdaD2wlcB+YpyTqePI1K4iqRExw/uGmwdDPdM7xqkUqQkyarTyfmoGMwrwxW+lPDYGN4gcxyVwjgrpFwQU786um/fvu/EclFJFWQGgXrpMmPxM2I2DK/mIcfOwmMS6fUhhKMUatc8uG/fgz1zQSEDOwUfuo0FU7jRcCWk8xde1CbPe2vqsddHcsYhpTG3NtCaybTmngKNc11O6qerzFw0ech7TF92Eh1OOg+6cg/0SPMrQx96HuAYLqeVUDjByagMfkjfyEOuNH1e8Pl8nEADxhk4ny9V0ZNfZqWnIoXdtIejXj5kMZxc8AW80vR9YWysXsjN4auvRx+ct7Q/9qQRCBhPxvrrsIpt9fXUwRlM1WedurN+Fm4u+BZ/93tf+JxhkFh83Ia6dKp+DJ3Xr29JR/v7o39pcSskmfWpdN0GdPD9O+rO9AtctpYKWXSifh4ObvD5xoKzIGWuvu/eYMqu4NEcvzW41ZRU8N77rs5IMBsc83F6K7SGs4wQgNddBZArf/DDr5BTuVAvj28dLim3Wi8pKTmtwEpKLrFay0uGt47L9RvwRN16IlvfsfSQQ4/UDVAaDYyUV3uJWZcYbawuHwlE6/DmhHszCrhHXMuuKkNVAMPEuxon3dNU0mSuRmB1tRkf96A8QrcOAzR0/ROvEhLN6vL7Ttd1j1rNhDDiLV61qvjxG3sRY+698eek5h0hHLP10eu6jq2BdCB/ZS9afBvu2vgYEsopgVjvBBw+DBO9tEI42Gl9bOMtnp+i5jVLz7H52/BpJU2J4rxNFPcC9GKRt0RTyWl4tR1ae8rOecYC5Bi9De/f4yWOcxhz8YTZ/PTTZvMEPuYQpMe7Zz9izjJdvuxs7zkEsLXEu3evucB6exeXOdu711uCmEOepZC126F12GpeYocTuTJxeGmPdbgVtq9dDMEdgjLM5yxy9CYm5h8nEt5FXeeYvSVboWFdAeQY3kL3l+OoxY6XPdU21+Jte+qyJROYzeX78Vb6yQUlG+H625qsy+xaZiT3MMJcu7y36bbrYSMd/j+MV29LyvFqjQAAAABJRU5ErkJggg=="
    }
    if (nome = "isana_feliz") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEUgZVMeYldTVFTulx4uMDA8LiJtCB9naGZga4etL0+eYmLmsFXV1tY8Pj4oGUMaSjkATjENUDwad1kSiGAisH4hjqB2YD1iYmJ+gIBqtZpUyNCgHT6AgH6mmaG/wMCe3uXDPV3CfSTEQGDPb4j3oaT3xn4AAAD6+/wbM07T5etOZ3EAAACxxc781rD1yqpwho/n6uwtt5XI2+MvRlE2yKQoqIwjOFQXlm2vu8RSdHiXpq/P1dm62eKJm6bMp4yOlpZwV1NoeoUveHQqmKVxViurtbrmp3oVi2obpHbn5uZ5eXpJJgxM1rOQZjDqupb///8SeVcvVlg2WGQvZmkliJZNyq9qaWmzhTUwFy1OiY13l6WMd0+OeW061a1EWmVzZlWwmoiqq67Hys4Qgl1jOhZzx8iNWBOy1NwyJzNNV1RsdXmWh3ipqqrNl3Lyuaf/4roTLE0SWU0MaksxhnxYeIV0pq8nmopQSE0yGAhZMxaMaU6XmJiQ2dLX1dVSlpRsSUmzeCnJl1DXs5Myo69JKi5utreJWiaXYxeLjYyStsO0dxquhkm3tra5ubnboXjvw5kTNzscd4luRA9mZmdsk5du1ciGXEwOAisXGhcWaWk6OjpISEhNq6iIaWeStLuteGrGmobHxscJCAgaGxsjqXxNNipORzZYV1d6URiHh4emiHa4k0zX19bV8/b29fUIRzsXc21ZWVlnSi92c1OTcTaZmZmqZxO3k3HKjGvSpE/nqpLt1tMnJyctLS00NDQ2wZxTtbJ/f39uhHVjybyUxM62oo644+fOeBHDhVLRuanSyLsPS00jPmIjk3lROEVJuMR2dnadg0yTopqfoKCuaS2qqqrvh5jump75maAbKz4emYIeqowA//8pKSk2SWMzYFEkfYtDHgRaYE9coJpNtZ1Lw5lxEyhnWmZpj6B8usCeGjuBTQWZmZmmVwu8YG62eom/v7+3t7bOVG7Dfl3LiCnNiIbGlzrAv8bMzMzrrEj4tj7vt3D45tQAAAAaGhofHyIrUBGxAAABAHRSTlMK32L/Yv//of/////rrP86n/+Gs////w17/v//df+o/////////wH8/v7+Lf7///78//7+//////79/v7//v/+//3+//7+///90HT/////Af/+/v7///7+//////7//v///P7///////7+/v6S//////////7////+//6H/7v///7//////////v/+/pyj//////9o/////w7/VFn///z//6xMS////mT/ef/+zf/c//8H/v//tP/+/////whOD///A////////////v//////if//jP8D////////AW///////////////////wX///8EzP///////QX/////ZmtKBHvCEAAACvFJREFUeNp9mAdcGskawL32rr7ee2fY2V122Q0IS0dQiYIBIogQsNfYa9TYEnsSEzVqeu+997uUS73e+9273u/e9frKtxhzJIH79MfuzHzzn6/MfjsQJ4ktaRIJSa5dt44kI7s2IY2QwyJR1pB3h3vjvgdBDs+z7QTdnbY1W9ZOdq/9IdLw2FTCGFQs2iKJDtkjmVg4jRy2AUCTQ1EacdWZYi+57tZsuM8pVql0OqUBzYwOSSObbbOnriMl5EyEsk0mhjEYGJPawCLbzf99+CNwgxBKSnpVKsrUi9il49Et2RT21nbgAOIwE7YBiROxAbFA2PFb9X08mMGoMIPYZZIY7kxFAhbEyRpMiZ+UClYlEGJMYJmHd7eqi0o8JlwLzRslsSAnkMbdalbDUsBgrRRHsASngiBmFm/kzcvPnHEbKMQqGYQ2SWJCyO1I3ZXftdxpADusBGKRmE6KYlFQnZ/fle9Ti5EtiWRESfFUZDWDslrDIsgLwYI/BMECTvDld3XV4XjFDXcBZ1jyPZAnSBtifPfWYYLQWAmCoKwcuERYOVaF3367y62564b4B1bO3iTuu9iW/PpGFpX46tQcR1kJjqAoQkQJ0MSApmCb/vjn8T+5akqUHbv2AELCbZjiKIESdIyaYXRCJsVxK7EPa4ABU36WHBcbAo/KH9aIGyMnwPf1mZy8kg+LlHeZ+jIx7Nb58LjEPS8Zj2HJcXLTgQMfiYRLpU3d7UaYiXUqDcGyhEalw7xUKiC0/T9h3ecl0SFPkPPCm9Na2mR/vN3OS7GVRRHCWrE0mIPQVDLtugDERaT20sC2ABAe7+6+RVqbg66THCyFPfYY+WVMCDkbedvt7d0Fe5t6lbwKRRUVH2Thef4yJsSG+s8a20NnWdaFwRGNIeD3l162J6fU7/cbOHAK8wRQ0mK5Mw8d6m8/BHo8PFso276tw+v12ktFRun+DrHRbYV7E8+iqbEsGT9hQ5cugZZTDU9L9tARv9pn2OcdAkrAcmSfesSw35uXDUNqJ0JLj8fabEtni6uagmIBsHe8cjJ/x7k5zp6eDRsGBtQPLd7x54TifotYI4ImNPtqhyI3G7n2VqSScohAvR3+k/nEuTkJCcXtKbPu3Pe7fKIlYc4vLQcNMMhJqWsciruqNNoQrwOLqVCHOp8ggJHg7hmyb2tdTLTMSahPcB60QC1BOh7ZyCeiQ9Ikv0ECBF/jabRsa91BLE9ImD59d/fQ/ke6UOEcseHuybvFA+WBF642Je7qegSGCHNTZlm8j+4IM6YvKRiye6lzYcZ0Z8/QrJQNgmjKdjIGZCnK4YmSxll5s1I+3/eQOO1fi5wFlqZPT19ubOxJgcHGAMHnoKUxIM3IhD2NgEgp3t/ungPzFt2w+V2Dod++aE49NPiCzcYUwDR6sAk1R4fAxncVpeSlpHioHYF37cXmRUucm4csBPerHvtLixYt4TfnhQjKkwIqRS7IcnQIYoHxcgMURY4L9fT3WAoKCixQ2IKz+g8WiI1QuFA2vAwUFkWHLEXWxrwUhirktBxX2Bvq3rzZUsJx"
        s .= "hK4hWAKIbkuxFuobFMySlLxGa2RQ4iLLvKFxg0nL8BRXCOoELvWs1GqJvuBgKVOoEqhMPpPTajnKRTEbGg2RSY6LjGtJI8VgnImBoeJWeipKGZHRSTswwAo9eqwtLOQE3sVQjSWRkY2AzEQ4WMhosKF4REtRWpentFggMosXOBz6IFWoxbgzJGgpbRBzTGEQT54IroHMQxj3MYjzHMbA8IXKyop9OLQgsSyxrPhebW1oayDAaLV1Tg4xfRijeVEh8wFSpyMIpsyz8lymMTExMRQ6nJi4AP48dTgE7TJceC9vIghdHUDmx4SMCCIk0FVXvAAmJToGjy5YALY4cRm0FpThFnVTL0EIIzEtmYdMLhe8dxl9qQvLBle1bWjbOkgPOoB1dqvxwbZVRx3YvbWTgfeh02mKEZPHEONyQWpH9FlGo74to2huRsbc1bRskF49N9xo0/MB+mwmAVl2MeixqJAtiMlkAJKZJTMaMzKy2Y738zIy9DStz3hQ8237+7MyioxGWZYIAcXJQ9/1m+0tE0B0WXTW3AwjQsfOH8wraqNlbRlZCH1zvmBuERiWpQOI6a3Ym43JrKW0IoRua2iCij90U4GxyOEoMsJLwHPwvKWhgRYhWqoWLGmOkR11HUC4zCxa5rho/+aPPxr79HzWRZnsYlb/oGls7k32iw4ZnQV7X1Vbp46eYqgEuK92ZaF2ZCsto2X2mzLGMjr6sypksoqs/r+OjT14px266dIRbeHK2j4cWQsiIDtZnF9b19LiM9Iymazp671jt6H9erin9e1fZYypKuzQTRtbW1rqavMxuzMa5ASizPm+V1taWpWdsnLZqo6v9pb/U5wHYv/aa6Q7VsnKHWVKgLT68s0UOhH1VGDwLW71LV7sUwdk5eXld1w48rlF9Az+9d1HjlwYfeqovlOvFjVaF/si0xMXGdflZ5bXpKaaT3qOPv30U0+tGjXqwX6HQ6QYR1d9drhzEH17GjRqTp5ZHhnZuIgXlzs9Pd08ZYo5/dU7nv7Hk+UAqKBpMSY03MgcekQP6g2vhTXS093wAku7BjI+jLJrUtNTaxRyc3qq+jNwSIzo6k6HTOboLIP4luuPda4qSU81yxVhxWx04/jVkDRIsFoOY/U1okr6m0fFTNBtK7JKA4FAb6BNdEm/+s10cZmaelCUq797rcddCesX5hlTZsyQm80KuL5mLIdpFU0fsseOHWPRh37why43ymFIYTbfMwOu5i+uhPYyZBlCWD5FFLNL/JyhaHBUwOJv3P7O79+5/e8/6KRlFY4GwIO4zGFFOUZoWQTk1Do4iteHNWbUOKfcAxpTFA2rIayjb/zt44//8oNRCO3qBgV0w6CzZkKznkG2dae+s2QqypY+UK9QKOLN2C0PyxS5e0V5BW384MknPxilK8pXuKErLG5sjgfV+gek2ZcdCkOOgzcaOICraxlVzmVIveK53fwKPa0/dAg+VvC7n1PUX4bkqJhatZrRwbFp2fErkDRyqm3ylGndLYdl5G440jO9n4waVwQCK4yjn/RCU+0OD+22TuraLp+MJ9w5JSFvHm6eOW+mDZUkgaKiSoc0jzKn/QNlhy9cOFw24D898qgG6arEsSQTsoFq8/D/SMmp678gkMNI41TUK56tMiCmOjd5fVK1M9TUFHppWlJ8fG41gwxVz8KwU4OGyVgnpbu3QKKTFElLXCpkrQbvU1PvSc7dtSs3Wf6L9evl8morUrmWgAIkd8vdMc5s8PgE71tShQU2x7MwKTk+OVnxenrq6+vXJ4sSn5y0EOewAq5acl8w4sG59sy2EwnZVpbNfvEZqbIqOTcXnIhfL48PS+603J9Kpc+8KLCsNVtAO2Od2cYfFr+c6PiN/m3F90urxIlXpLqqOneaNLjNvxHOhnB2f3g8OuTfkhe2I6HBMvBIiFcq75fumgYGJIUlPr46SS5Plt7Pv/LIgKVBh7a/AOpRIHvIZkRgi9cP37GkSlGku6qqp+WCgB0LcyEsVUoY4vd5LZhAzeSe6yF7yPlItdHrV1ZOEJTiBeYsBIFL5TSI7LRwX6XS792oQn/6jjIJeY9cg3R7vTwgpJGinPhQSquTwbeFynCrkvfu1cH30veugcAvHYJlAFaRRpfKajFFuyonyJXSAYsw8ZNKJGQZ4opEV2JJZRXEOL56UgFcKuImy4nk/8D37bhWsboyAAAAAElFTkSuQmCC"
    }
    if (nome = "isana_focada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEXppzjxskv/xkP/0JrX4t4AAAD6+/wbM0761bBOZ3HT5esAAACyxs71yqlwho8tt5UvRlHI2+Pm6uw2yKQoqIwjOFQXlm1SdHivu8SYp6/P1dmJm6a72eKOlpYveHRneoQqmKVxVy2rtboVi2obpHZJWmXn5uZKJw1M1rN5eXovVVlpammQZzCzhTT///8SeVcvZmkliJZ4mKZPVlVMyq9udXiLaVCMd0+Xh3jHys7puZYzGCs3WGM61a1zWFRyZVWLd2qy1N3MpozZtJUQgl1OiY1zx8j/4rpYeYZjOheNWRSmhnOpqqqprK4TLE0SWU0Makswhnx1pq+wmYUnmoqLWifSmHEyGAgvKDJQSkxRlZOXmJiQ2dLaonjX1dXnp3pYNBaSt8SxeSqvhkjtu6Qyo69utreXYxeJjoy3tra5ubnGl0oMAS0TNzscd4lmZmdsk5du1ciJame3opD1xpcXGhcWaWk6OjpISEhNq6htRA2GW1LHxscJCAgaGxsjqXxFKjNORzZYV1d6URiHh4eTtbuwdRq4k0zX19bV8/b29fUIRzsXc21KNSVRN0ZZWVl2c1Nxg3aZmZmpaBLLimTRx7wnJyctLS00NDQ2wZxStbJ/f39jybyRcjiUxc6waiy1lG244+fMl4j4pqLk18sPS00jPmIjk3lJuMRnSyZtS0x2dnaETAudg0yTopqfoKCsdmiqqqrQdg3UhRnOlTzMoVTjrJEbKz4bV2YemYIeqowA//8pKSk2SWMzYFEkfYtDHgRaYE9XoJlLw5lvV2Jpj6B8usCZmZmoXBSse1y/v7+3t7bDfV3LiirGu7PAv8bMzMzwlxrzlZv/58sAAAAaGhofHyIeIiIaSjkATjENUDwAVVUad1kUelgSiGAvHEs5IRA+Pj48Pj4/PDQtVEcoa1A4cVUhjqAisH5IL0NKSkpSUlJdYGBMb4Bbsp1UyNByPiF2YD1iYmJoaGZnaGd+gIBqtZqPXGWJf5WAgH6e3uWmm6i/wMDFh4PasWbTy88NZZKtAAABAHRSTlP/////+wH8/v/+/i3+//7//v77//////3+/v7+//7+/f/+/v/9/tD//3T+/v/+Af/+///+//7+//7+///+/////v/////////+////kvz////////////+/v//h///u/////7+//////6co/////9o//////8O/1RZ////rExL///+ZP95+/7+zf/c/////wf//7T///4ITg///wP//////f///////////v+J////jP8D////////////AW//////////////Bf//BMz////9Bf///2ZrSks6n/8DhtOz//96rP/LEwn///9gXWr//////w2fo3v+//91//+o///bmIugngAACrVJREFUeNp9mAVcG8kawHmSSWZ3s9ndJmw2SgIJEKEpIdo0ChQpWlzaIgVaaKFA3d392t5V7tpez9393rm883fP3d3d3/s2QC9tk/v4/bI7O9/855OZb2fJkmSWIomEJDdv2UKSqY92II0Q4JAom8ibk0+zPgVBji6zHgDdA9ZNuzbPPN78Q6RhsNFD69Uc2iVJDzkqmZq4iBy1AkAToCiNOOsC8Sm55c81cB9wq9VarUqPFqSHFJGd1kWFW0gJuQChGqORpvV62sjrOWT9wVfuewfcIASPZ0itpoxDiFu7Or0lO5LeWk+cQCymkzYgcSDWIw4I+//K38GAGbQa04hbJ8ngTiESsCAO1mBK/KXUMCuBEG0Ey+yMq4Nv89iNuAKav5JkgpxBGleHgYepgMGZKZbgCFYNQSx2b2cM68+fd+kpxKlohHZIMkLIfYgfKB9Yb9ODHWYCcUhMJ0VxyMKXlw+Ul/FiZD2pjDQpLkRmAyjzGg5BXggO/CEIDnBCWfnAQCPOVv74f8AZlXwK5BHSiuiyWxsxQWjMBEFQZhZcIswsp8ZvvDHg0nz+O9l37V60Q1x3mS354y855Clr5FmWMhMsQVGEiBKgiQFNwTL9+nezv3HNkDQrdvMJhITfYIqlBErQ0jxNa4ViimV34zKsAcZPJZJv5/0kMwS2yj82iQsjEGV6eow2RsUkRcqEjD3FGFbrctgu33pOsjqDJafJHSdOvCMSTvm9zb1hGIm1ag3BcYRGrcWMVCogtO/LSd3nJOkhj5DLkovT7Pc6but1MFJs5lCKcGYstQQQKiSLbghAVkpqT/XtjQLhtubmH0krAugGCWAprLGHyA8zQshFyNnr6G2uusc7pGLUKK2oGQsH+/nDjBAr2jMR7o1McFwIgyMafdTn80/bE/D7fD49C05hhgBKUSZ3lqGLe3ovgh4DewvVOPYOO51Oh19k+C8Mi41mM9wbGQ4VZrJk9RkrOnUKtGw87JaaDU/4+DL9MecGoERNTxzjx/QXnJU10MXbEFp7OtNiW7tInNVoEQuAY/jls+X7Ly21DQ4ePtzXx9+9av8/c9x7TGKNsBjRomsdSl1s5OY/IbWURQQaGvadLScuLc3JcffmL/nvsd+VE105S39mOqmHTlZKXedQ1jWl0YoYLVhMRYb5coIARo5rcINjb8cqomtpTlOO7aQJagnSMshKPpIeUiT5CxIg+Bp7q2lvx35ifU7OnDmHmjdceGAAxZaKDddg5fftUB4Y4VpTsq6tR2CIsC1/icn54P4kY86aqg0OJ3UpyZhjG9ywJP+wIJqyj8wAWYsCDOFpXVK5JP/xY3eLw76w0lZl8r53fLqxfTAfOlujBBNAazNAOpER21sBke++0OtaCuNWPr3zfr1+j2Pl0iZoMFU7w/mAabVjI+pMD4GFH2rLr8zPt1P7o/c73IaVa2w7N5gI9g+DjhdXrlzD7KyMEJQ9H1TaQpDl9BDEAeOldiiKLBsZ3DNoqqqqMkFhsyzZc7JKbESShbL9JaBwKD1kLTK3VubTVIzVsWxsKNK8c6fJ"
        s .= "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"
    }
    if (nome = "isana_assustada") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEXgkiApKisgZVMeYldTVFTY1c88LiIybZFnaGZdZoJis5tmyeKdaWE8Pj4aSjkATjENUDwad1kSiGAisH4hjqBiNyhJL0F2YD1iYmJSRmJ+gIB4veSpXBaAgH6mmqG1qcm/wMC98P7asWbykpj/z0j/04AAAAD5+/wbM0761bDS5esAAABOZ3Gyxs4tt5Vwho/m6uwvRlHI2+Q2yKT1yqkjOFMoqIwXlm1SdHiuu8SXp7DQ1di62eKJmqaOlpYveHRxVy5neoQqmKWrtboVi2obpHaMd1Hn5uZM1rN5enpLKA5HWmX///8SeVcvZmkliJZOVlZtamizhjXPqIwvFSovVlhMyq+OZi2MaVCPem3puJU2WWQ61a1PiI13l6Wqh3PHys4Qgl1sdHdzx8iOWBNkOhWxmIOprK6y1NwTLE0SWU0MakswhnxYeIVwVlGpqqrYtZcnmopPSU11p7DS9frlp3hRlZNzZlGJWyuXiXmYmZmQ2dK0eSrPlnHboXbX1dX/4rkwJzRYNBaKjIuRt8avhkq3trYyo69ttreXYxe5ubkRAy0TNzscd4kjCyk1GQdmZmdvk5hu1ciydRm1oZHFmU0XGhcWaWk6OjtMNS1ISEhNq6htRA1vRkt4t9OIa2fHxsf/6McJCAgaGxsjqXxNN0ZORzZYV1d6URiHh4eTtburZxOoaCu4k0zKimjRxrvX19btvaT29fUIRzsXc21ZWVllSS12c1OZmZnMmInmqUn4pKHxxZUnJyctLS00NDQ2wZxStbJ/f39uhHVjybyGSwqRcji6I1ipemmzk3G44+fnnCsPS00oG0UjPmIjk3lCKzJaYFRJuMRxPUtvWml2dnadg0yTopqfoKCRxs+b2O2qqqrIbgrIeRXMiyvOpVXwtEobKz4emYIeqowA//8pKSk2SWMzYFErZIYkfYtFHAJKhqRYnMRXoJlLw5l9FEJwJERpj6Bmq9SMXFGZmZm/v7+3t7bDfV3HiobIlD3Av8bMzMzprIz0sH4AAAAaGhq/2ncPAAABAHRSTlP/WgrfYvH//qH//v//rDqf/4az//////8N/3v//3X//6j//////wH8/v/+Lf7+//77/v7///////3+/v7//v7+/v3//v/9/9D/dP/+Af/+//7+/v///v///v7//v/////+//7//////P///////v+S/////////////of//v//u//+//7//pv///+j//////5o///+//8O/1T/Wf////3/rP9MS////mT/efv///7//s3/3P//B/7/tP////8ITg///wP////////9//////////////+J//+M//8D//////////8Bb////////f7/////////BQTM/////QX//2ZrFVWiRAAACthJREFUeNp9mAVcG0kXwHOun7t7JlnJSpOw2TiBhBJII4RYgwTX4k4LBQqUFinUodS9V3e5q9u5u9t3bt/5fd/3NkAvbZN78NvdmXnzn/fezLydjUgcW1LEYhxfu24djkdWbUJqPotGgqzG7w3Xin4AgQ/Os+wB3T2W1VvWTlWv/RFSM4QxROlUNNoijg7ZL54YOAUftABAnUWSamHUWUItvu72AnjOsqtUWq1Ch2ZFh6TgTZY509fhYnwWQgVGI0XpdJSR09HIcsP/nvgc3MD4UKhDpSKNHYhetiS6JZvC3loOHUIsQYVtQEJHQodoINTcyd3PgBmUiqAQvUIcw53piCd4obOaIIUrqYJRMYQoI1jmYGx1XHvIYSTKoHizOBbkBFLb6vQcDAUM2kSyGI2xKghihn0jo1955oxNRyJaQSG0SRwTgu9CXE9Oz0q3DuwwYYhGwnSSJI2sXE5OT06QEyIbimREmeLpyKQHZU5NI5gXjAZ/MIwGHB/M6empJuKUN90CnEHxD0Cewy2ICj5TTWCY2oRhGGliwSXMxNIqYtWqHpv6lpviHto6Z5Ow7mJb8tubaRQKVnMsS5owFiNJTEDxUCQATcIy/fHP435yVZcoK3btIYT4OwiSJXmS11IcRWn5DJJltxJBQg2MG8XinyXeGBsCW+VPq4WFkeVjOjuNbkbBhEXCBIydGQSs1vmwXW58XbwkhiXH8U2HDn0uEHY2ehtayqEnoVWpMZrG1CotwUgkPEK7/hvWfV0cHfIcPi+8OE2NXs/2Fg8jIUw0ihDaREisWQhNx1OuC4AoYmp3du3wAWF7Q8OtkrIsdJ1kERJYY0/j38SE4HOQs8XT0pB7wNuhYFQoqqgYKw37+ZuYEAsaHilvqR+h6QABjqh1PrO5cdKerEaz2axjwSmCwYCSEsudeejicMtF0GNgb6ECz47FTqfT0ygwGs8tFgoNJng2MjSaHsuSJScsaOdO0HJzsFsKRl8yc0HdQecoUHyGlw5yQ7pzzrwCaOLcCC07HmuxLZsjjGq0CgnAs/iRkzk1l7rdvb3Ll3d1cY8uqnk23j5sEHKE1YjmXO1Q5GLD196OVBIWYahjsflkDnapOz7e3pI89+8H78rBmuO7f2nYpoNGVkJe45DoqtRoQYwWLCbrF3M5GAaMeFvvqGdH3SKsuTu+Mt69zQC5BGkZZMGfiw5JEf8e8RB8tWPAsKOuBlsZHz9jxr6G0XNP9qDCbqFg68271QHpgeGvNkV0dT4CQ/iHk+canE/VhBkzluaOepzkpTBjhrt3dG7ycl4wZRceA7IMZTFYaGBu3tzkrw4+KnT790J3rsH74unJwsbeZGgc8GFMFloWA9KEjIRjABDJ9nMttm7ot/CmzWd1umHPwu5KKDC5m8uTATPgIIyoKToEFn6gPTkvOdlB1vjOeuz6hUvdm0cNGPubXs9bCxcuZTbn1WOkIxlU3g7ALEeHIBoY71RBUmTZ+t7hXkNubq4BEpt17vC2XKFQH06UVe8Qd91Go+iQZcg0kJdMkYWshmULO+obNm82hFgW"
        s .= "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"
    }
    if (nome = "isana_brava") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAEQAAABECAMAAAAPzWOAAAADAFBMVEXj39etL0+Vbl1qtZqgHT6AgH6/wMCm6tTDPV3EQGDPb4jiozvgrV4AAAD3+vvU5ewbNE3l6+9OaHLI3OQAAAAtt5Wzx9AvRlJxh5A2yKQoqI0hOVPL1NoXlm6tu8RO1rBKyqpne4WYp7AveXOKm6YWi2qz4eVTdHpxVi0bpHbn5uZ5enqKlZmqtbqy2+L72LX///8SeVc61a02WGN2l6YQgl0sh3hEWmZMiYyMdEn0yqoxZmipqqq409zHy87quJQTLE0SWU0MaksvVVpbNRVQRjeLWRaIXC2Vt8NQKg2OZjCNaU6NeGyveSuth0l2xsWXmJivhTenq7HX1dUnnIZGNypuSRWmZhPZo3cklXlJSVFXd4Na47dnaGlmc3hwk5R1pbCsh2q3tra5ubnIqY0TNzs4aEc2wZxOVy50ZVFmZmdst7hv18V19MeUYxeLjYuUsrv+47wXGhc6OjpISEhMVVlPmJV4UxhwVkxj57uEW06JaWi5lXSr99zLm0fUlm3VspLHxsfT+u0JCAgaGxsjqXxYV1dFw5yXh3eHh4e1k1C5+ePX19bkpnv29fUIRzs5IxZZWVlSrKRqSiecgkuZmZmM2tKL99GqayjSyLkSa2MWdGknJyctLS0rLTE0NDRMYTh1aDl/f39jybyWcTKN686ydhu2o4/MlDXas2rpu6MYKz0PS006Gwo7Oi4jPmIxd1Rdoph2dnZuhHNx6MSfoKCRxs+zYm+qqqrJiSfPjWbNmYrWpFHjum7v1d0emYIeqowA//8pKSk9Qj02SWM1XTxVZExXhnhUs6hxEyhhWGJwcUp8usCeGjuZmZmOoZuf3OC5f3G1eYitmYe/v7+3t7bOVG7Dfl3BgV/Wh4jAv8bMzMzuhpjlqI3rw3fwxZ7/5MAAAAAaGhofHyIeIiIaSjkATjENUDwAVVUad1kUelgSiGA+Pj48Pj4tVEcoa1A4cVUisH5KSkpSUlJdYGBMb4Bbsp1hBxd6CidlPQRhT1hiYmJoaGZnaGd+gIBmpZXxH6KvAAABAHRSTlPx///+/3Wo////////Af3+/v3+/i3//v7+///+/v/+///9/v7+///9/v3QdP7+//8B/////////v////6S//7//////v/+///////+/v7+/4f++7v//////////v/+/v///5yj////////aP/////+/P8OVFn+/////////v////+s/0xL/2T//nn+/83/3P//B//+/7T////+//8ITv4P//8D/////v//////////////if//jP//A///////////AW///////////////wX//////wTM//////0F//////9ma0pLOp//A4bTs3qsyxMJ/2Bdav///////w2fo3v/rMXT+QAACj5JREFUeNp9mHVAG0sTwHnvc8nc3d7l7ogbJIQIkECQQnAoDqW4l1KkxVqkWCl1d5dXt+fubt9z+57r5+7u31wCfaFNOn/cZndnfzuzO7s3lzBZaImRyThu3fr1HBfYtBFUhjQGJFnL3eJrDbsBgutus+5E3Z3WtVvWzTWv+w2oBKJvEm0aBrbIgkP2yPwTx3DdVgSo0nheJc26QGrl1v+nAn+nDWk0JpPSBguCQ2K4Muui6PWcjFsAUKHXi6LNJurNNgasv/7hPe+iG5ShqalPo+H1fcCsHAxuyUaft9YDB4Alos8GkAYSGzBImPmK+TYBzRA1RARmlSyEO9FgIAZpsIrw0pPX4KwUgKhHyxqFlGHzyaZGPanH6p9koSAnQJUybDTjVMhg7DxLMRSrwUV0D+UIxr1nz6bYeGCUIsBGWUgItx3MPaU9e7NsaIedAgak7eR5Bjzm0tKe0kSztLJNgYwgWxwNdiMqm1UM4L5QDPpDUQziDImlPT0tRK34bRhyumU3gDzEWUFMfKCFUJTKTlEUb2fRJcrOMhry6qs9KaqwX6pr+xdtlOIutCX/+iMDTYktZpbl7RRL8TwloQxYJYjmMUx/8iv1T+cNCRKx6w4AGP5CeJY38AaTaBZFk8HNs2w/SSQqZPxeJvtF1O9CQ/CofG2tFBhpRUJ+vj5LUAo+oQWXPt9NMFqX4HH5+dOywRCWHOc2HjjwrkQ4srkwr3gURxKTRkUxDKXSmIhA0waA7T/w6T4tCw55iGvzBad9c2HB4eICgSZ2BgKEsRPakwYQzcVctwBhAVt7pGRrERIO5+XdQdenwXWSRmiMsfu5j0NCuEVQXlxQnJe7r7BPKWggqGgED4Pn+eOQECtcuDha3HWRYVyEgRDCEIFCSkwod9pg4kLxBOoJeriB6AUGokNZMnjCCkeOoFaWGW4o5iyAlcdDBdvKRb6ZPOA7csBQVCReAZGOSJ9Qs/4AePSwaL5DgcHGrfs3aGgWbx+MjUgHjpaCxCcSBJlYZ0BF89c4FDbvarSCYAJpIDM7IlB8XGwEkwBW7qHgkBjZf8EgSMpvRs4Ou2rJLBE5EkYwzDclbP59hIZQb6IexbCsb7xqljFbspTDQUmmbOdCQFZCmsBSByP9o1jqegjrL1RCGqwMASkDPblqPu+DqOYsUAWSKaKHsuAQDHzBjQZLingF+VEqnw9Uqr/k/X2UW8BdDg4BhtZII1hUk+5EE4+j8Dcx+EqJ5e+jNDQDwSErwa7E+fE+ZFNNBgfF36pHVCplqvPwUsmL+WIqQjRokVITuChhgde8TWD7eVHgqXyaJvn6iab+1FQq3/P5Zn2qg6VEWqA16KerX8MKtsBNDpu3ri5KT4ibpDoMREkLF4vcFDKmndPEkWoitCD0O1JZg+DRs655KxsAWQDEw4sqYhtqdvCp+dLNWs+7h2q8Xm+j6KLpxvbGfgfv8BBW5D1kLiO4BtIGhOSLwDY+QnjeIRat6UJrutbsWFNTM0QLyq4d3tZ6h6MliwUxnxBoCwpZgpAWE0WJaxr7I5tPFpwrttwx"
        s .= "6t1RU7NjR84dXQXn8gpbSeoDgp6iTC0IWRIS0myQIEU9zZbLjz82NfVYQR4yavL2P/7dqampSyNDB82FfRRlaA5pSRsurAvfu2J7n2D5bP8Ld724+fSlXov30337Hz99113NRecuVWW9My1SlCYrSx9iTe4H0eXCGGuebrVc7qyNu29mm/z5w72tN28teV6uPQ/nI3LKq7ztzRiILpcI9weFbAHRLSLEfTHpclJtw3mYWa2Vdz5cdfqzU+ENkzCp1dYWFCe148ngUXEu6bs+2NxkcU7O4sUFlzvizgNsW6HV1Rbkbi2pbdgGcOg+bXjHhZHFkgZx3yDY3OT27IXZC0u2RtyH9+nModU6hSW35rR8EmuTK7ThCb252J19O3GHCjbcnRayOzsbISV3z8xMbptc0aCTn6p67JWDsG1y2yHJrlyEZGfvRsXgW4w3Acmv370Qpyout8+sXnFoxWrtJrRkKon6hr+2LCF3BLsX7q7PJ4F3QQBkJ0NKE59dnLP4dstUk1bX0NCg1eGwqvLy/+m0DasbtJvkHdVVu1Hh2cRSwuwMBjkBvLE08e7lB4frLJfORYTrdLpNyxSd1VWW73QqdL5awkjvvrrhg8vvTiw18nAiaFZgS1w+nLh8eWL9zQXFI0Y5irozt2piore4U40VhbEq1/LOi5LG8PLEwO0JC1hX896ze41arfF7jW9VPXy4s6Pj1Ej1P5KSk5NGHs471dHRmdubfSTs3gRJ4+xec8DKhgW8uFLQZmN4uFE3/OCHlt4L1dXVvZZWZ3KyszWvGCvVuZaaadtffRo6XQq+wGKugQx2Q0WCVqdNUMiNOi35MLm1MC+vwNLq9SYnez9vtWDNsnn6LaLTGuUKn2IF/HlwPiQGN9gsx77KBElF9/KnaEHyF2Pjts1FRUV9RWNfJDu93kdf1knTJFSiotz85Ws97OqyfmSMC4+LkxuNCizl/7ziTHYOFL7NPPHEEwy8XTiA1SujcuxSGI3L4rA0fnR1aWchqwCIPFwSo0t6xinqvAPJzvaXbnrtq6/d9O2/TTuTB7x1iEdxGX2KcgKwKgByZj2m4pU+jbiErPBlqBGuqHt0wOkce+lb7733zb+POZ0Dj9YpsBk7sxL8mpUiWNef+dKSaKigaysVCoXaSFLkPgmXp4xfGXCOPvjJJw+OOQeujKdgk09SiFGNqpW1dMWsQz7IcfRGhQm4uV7UpM1CKhVPHRPG253tExP4GBeOPaWonIWkacR6s1k04afVquNXITFctHUuJbMfk+M08hRM6cW+98dGx4uKxkfH3u/DqjnF13XMPqdrnc2M/e6ckXE/7i5b0LbACk0RqKjIMIHqDfHepJI1j3zwwSNrSpLubX5DBaYMqS9CD1ZULev+ESc7c/0HAtcNqixFpeLJDBuImfFRGyIys7oKC7s6YiPU6vhMEWwZT2J3lgq6uVCZ0i1bcKMjFBFHXRqwZ6L3Wu2yqPhdu+Kj5H/YsEEuz7SDxnUUFXBzt9wSImfD4+O57WgGMTBpjUsjotRRUYpNOu2mDRuiJFFHRSwlaYyBZBy9zRNwcK7N2XaCocLOMBXP3UorM6Li49EJ9Qa52ifxsfE/o+lbnzMwjL3CADtD5WyD90hZsEnISdo6dCedIQ28KpkZmfGxtGdrUg7mhpgT3zMYHPJ92TPbwVBnKdnfJSiVd9K7YtGACJ+o1ZkRcnkUfafwwv4SS50Jtj+D6kEge7gyoIilPAm/sWilJPSujMzYeBS0Y2k8LkuGEruEV8othIIybs/1kD3cEtDklCcp0/0EpVTgmKUoWKTH4srG+trSlUnlORr4+peUOcjr3Fow7SsXEEEHitL/UNKZUejbUqWvli6U7zPhd+nr10Dwnw6DpQRnoYNLeqa0RbvS/eR0usRi8P+lEghZBexJyZVQkp6Ba6zOnFNAl06yc9eJ7P9k9PzliJG/vAAAAABJRU5ErkJggg=="
    }
    if (nome = "parry") {
        s .= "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"
        s .= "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"
    }
    if (nome = "arpao") {
        s .= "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"
        s .= "zRS+v+pDL4zyWsKyl7bf3Fnnl5f9Eo1wQh0bdrtM71cLVcPZxSHEWy1QMnDS1BRcXJDfuFEiNtmXSZdyjDM7HE9RYIDOTBvjPIynCa/1rodZmTGAIWk664jf2eMfG6JJKM52wqROIcuZOUM81AKTTxNtBI/h1UOyK3kPUB3QhpAZKnH8KLf+okN5qPuFYC59C+oSEUgSnc4gJz2QUEQIlzz5D7ITP6bhetJJVGBfaLpInzQazFikzzjv9znLHc/OFnNHLw5dn8rT17FrW0nPuDpMmyvmcwxJV10N1EQlTGmBQ6UqWUNqatbkWwaMvNCsAgL7GsiUGlXekffZCcXXsDt069LEsVgS9u3dduy3iKJ0TLbeboeSzVyEE/ke+WgREYzDaoz0WSUbFMiNr8ah3DQoUwKLzT5ZCG2dnq7EuPTnmmVva++bAf8wB6utk3Vn2IlMAo7TVqsL8OhMVkIprEZc1Fmd/rdQa5549r3wH2DVFG5X1KtNiqHkOFGid+RMG29t00jndGdzhknalchgOkGlzJBySIzmtMmF+LlPsVaj1ILTYV8ELOVWAc+j/z3iUqnsdDDPyXH9nTOLncBI5x4heIdiRB6hw2AgPMBMrepZjaCYFHjpFRUHRIwwSyaFTlNU6oJlzSxDWUYfzneHhzlEEdXBuPXsXZNgHAHcyVG5L8rYNbPTBVkPAK0JSoxFmY3w8+LUVOCpdCLnp1N9AuviQYjmY6af7VH9zP8oJx70j3WX87lE765ePuelqi6FOAGvxNY8KJNGRrYTVKe2hoK0UC2JylTwn5y6QKWFebH16FGEht9Iw0VyktTrjuxr2Jyjv4ZCYnFPmDHynEiRqJN/qfqMqI7LuqqfAvpWyA53OR8MPnn7ePOJejUQykbhCjkPkNCJ5Xj5nnX9Fw59As2HWenBknhI7djkKKkFk5Wms0ZWjg0HZuWg//W8P4li6k5lIB4zku9wlviYBcoigxYMGvQQnwsoazN9cTAQNAhTP9Uvp9DQp6Zoipj3Zl9vQN2vNPZ2qAlHjo/zOZ2VNT9q2+129J7Bt0zVpC/OUJeyhVoT7kQ/XWnV0eEq529fPjmdvzmI+sxUZk9QNx4cFSN5iqIhwy71YVujjcEFjjONTsORBQx/daeRUkOt0O1R27es3Ggw92YaKOhy/EAtxfxxpLOkdu9aEVW0BI1uJnSTY0Z5roxZ9BHGaLlWhFRvPJuUkLo52FQx4NOE77AlZcmbe9A/cjmXz91/tWUjc1zZAueSltf1y2w/I4ez0IrjhCbXGU/LkDoQvLKp0pfCO5xt0y+9tmjwwQCiM5589v6dLen1HwCX/XKJ1be7G6GFYQUbOdZ9D4tlEX88w6pmDAtB5RFF7u4ehvqeZ9BvMHHFyG5zy8pX7yB+hWGfgOktbTyq0X2KS6tFq6vjDuCP3h4McHCzXqdZl5hP0CNtwu7vYlVseBcS/hz2xk4kY+9dF+1yeqs3uf3Tbo6deGOngd3DitKGHJZU9YACbEUGkPqSJaLyWgVYuYmP7zmuLhF69+dpdCKu4rhy2B9Qyf4FPYjukeTVhokUXIqxgdT0AbPlLxHWLW4c+2799XHvuh6L3kzZBOsWXUL6m8B3dOugnnvFBuuz01LD2Im/9zcFW2Jz2Fg++a6wjQsxCmVZNaPj2ytcXsX8OpogE6fq8esFhS6Shu7EFdrHX88hf7wWPHFPd1Znye+8MzVa2hutiTjxteV8S2l/4o1gmvOkdrOO/Y4iauIrGkoHCJNhgDssUD/xTvI3ikWdN3ozrdZu1LW2NPHy7csSO8mtT3frnb95w3DPFWvtjl/6jGtQ7QMeo638T0RT/h/k358rITx7RsrGAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_verde") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEU14KE14KE14KE14KE14KE14KEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADLr3bdAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "judgement") {
        s .= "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"
        s .= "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"
    }
    if (nome = "nota") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAA4AAAAOCAMAAAAolt3jAAADAFBMVEUAAAD///////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACkWbzrAAABAHRSTlMAA/tWjs+2ZQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA5QUYUQAAAFNJREFUeNpNzoEOABEMA9B2tfn/Pz7FoRHJSzHACNHlfYdo0XhsRpK81LUJRcclkTk5ztCsXNVqGQW/rsrKwSZXCif/oTVZ3GNWqzPEd/X8cC/nA2xgAQ8LgdiRAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_carmim") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEXoJE/oJE/oJE/oJE/oJE/oJE8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADpF1/HAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_azul") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEVf4+xf4+xf4+xf4+xf4+xf4+wAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAC7wpgOAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_vermelha") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEX/TW3/TW3/TW3/TW3/TW3/TW0AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADuTR0cAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_roxa") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEWbXP+bXP+bXP+bXP+bXP+bXP8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABiYkdPAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "aura_laranja") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAMAAADVRocKAAADAFBMVEX/mlL/mlL/mlL/mlL/mlL/mlIAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAABiplpyAAABAHRSTlMHLU5ujakAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPd7+owAAARZJREFUeNrtmFsOwyAMBMsj979yoyqtAjEJ2AwflecAO7LSgtnXy3Ecx3FGCAVo+HRJaALHT1GER+h8kyF0QudrDdeceDDH0AhvSKz5UcBmeIy/KPT58Qa1oTO/MCD5SkMzP32wG+T8dEI2mPJThcUg5CcBwaAeIKVbw+AIvfmSQTfAKTLvCIahEdr5+UfbYBHkfDVYBFV+rmgY9AN0CsKwoJFfG6yCb+q2UxrUgigItgNBELWC9CRIUwRlvjiCC2AB+JG5nyn+R1t2VEw/7PDjet2Fw1+Z1KWPry384oWvjvzyi6/v/AMEf0Lxj0D+GYs/xPkqgS9D+DqHL6T4So0vBRfUmnwxu6BaXlCOL6j3HcdxnH/nDTprGOn92M/nAAAAAElFTkSuQmCC"
    }
    if (nome = "bolha") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAA4AAAAOCAMAAAAolt3jAAADAFBMVEX///8AAAD///////////////////////////8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAHGQKBAAABAHRSTlMzAE4L9NOUcqEAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAPnC87wAAAF5JREFUeNpdjwsKwDAIQ2OMtvc/8dK1DDpRyUPxg4iMAIktnFgqOy2RMdS0tUYkgho9YRuiq9UtdZpnOYtzoRXlKKJNueWKzA/dDBx0c9Y7FmfUWrRpL/qdcR95v/AA2m0CAPr7NJsAAAAASUVORK5CYII="
    }
    return s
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
    if (SemPeixeSeguidos = VigiaAvisar) {
        Avisar("ATENCAO: " mins " min sem pegar peixe. Ja conferi a vara e continuo tentando."
            . " Obs.: se essa vara tem minigame proprio (Noiseform, Stellarwave, Verdant Oath...), o macro ainda nao joga ele.")
        Anotar("vigia: talvez a vara tenha minigame proprio (o modo normal so joga a barra branca)")
    }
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
    global HotbarCam, S, HB_Y0, HB_TopoMin, HB_TopoMax, HB_Vista, HB_Lugares
    cam := HotbarCam
    if (!IsObject(cam))
        return -1
    FotografarCamera(cam)
    for i, v in HB_Lugares                            ; PASSO 26: 1o olha onde ja viu a moldura antes (rapido, e
        if (MolduraNoLugar(cam, v)) {                 ; funciona mesmo com o cenario todo claro em volta)
            HB_Vista := v
            return cam.x + (v.x1 + v.x2) // 2
        }
    bits := cam.bits, larg := cam.w, alt := cam.h
    lmin := Round(52 * S), lmax := Round(84 * S)      ; tamanho de um slot (na sua tela: 66px)
    v := HB_Lugares[1]                                ; altura e tamanho certos: os que ja viu, ou os da tela 1080p
    yCerto := IsObject(v) ? v.y : Round((1010 - HB_Y0) * S), tam := IsObject(v) ? v.x2 - v.x1 : (Abs(S - 1) < 0.01) ? 67 : 0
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
            if (comp < lmin)                          ; curta: e texto
                continue
            if (comp <= lmax && MolduraConfere(bits, larg, alt, xi, xf, y))
                return cam.x + HB_Guardar(xi, xf, y, larg, alt, bits)
            if (tam && comp > tam && Abs(y - yCerto) <= 3) {   ; PASSO 26: o branco do cenario grudou na linha?
                a := MolduraNoClaro(bits, larg, alt, xi, xf, y, tam)
                if (a >= 0)
                    return cam.x + HB_Guardar(a, a + tam, y, larg, alt, bits)
            }
        }
        y++
    }
    return -1
}

; PASSO 26: guarda o lugar de uma moldura (no maximo 6; o da ultima vista fica primeiro) e devolve o meio dela.
HB_Guardar(x1, x2, y, w, h, bits) {
    global HB_Vista, HB_Lugares
    ; o ponto branco do cenario pode ter entrado na conta: anda ate a linha que encosta no miolo escuro
    lin := bits + (y + (x2 - x1) // 2) * w * 4, i := 0
    while (i++ < 8 && Branco(NumGet(lin + (x1 + 1) * 4, "UInt")))
        x1++
    i := 0
    while (i++ < 8 && Branco(NumGet(lin + (x2 - 1) * 4, "UInt")))
        x2--
    i := 0                                                      ; (em tela maior a linha pode ter 2 ou 3px)
    while (i++ < 4 && FracaoBranca(bits + (y + 1) * w * 4, x1 + 3, x2 - 3, 2) >= 0.75)
        y++
    HB_Vista := {x1: x1, x2: x2, y: y, w: w, h: h}
    i := HB_Lugares.Length()
    while (i >= 1) {
        if (Abs(HB_Lugares[i].x1 - x1) <= 6)
            HB_Lugares.RemoveAt(i)
        i--
    }
    HB_Lugares.InsertAt(1, HB_Vista)
    if (HB_Lugares.Length() > 6)
        HB_Lugares.Pop()
    return (x1 + x2) // 2
}

; PASSO 26: a moldura ta EXATAMENTE nesse lugar agora? As 4 linhas brancas tem que encostar no miolo escuro.
; (Com o cenario branco em volta, um slot NAO selecionado tambem fica cercado de branco, mas 1px mais pra
; fora, porque a bordinha dele e preta. Por isso aqui nao pode ter folga nenhuma.)
MolduraNoLugar(cam, v) {
    if (cam.w != v.w || cam.h != v.h)
        return false
    return MolduraExata(cam.bits, cam.w, cam.h, v.x1, v.x2, v.y)
}

MolduraExata(bits, larg, alt, x1, x2, y) {
    lin := larg * 4, comp := x2 - x1 + 1
    if (FracaoBranca(bits + y * lin, x1 + 3, x2 - 3, 2) < 0.75 || FracaoBranca(bits + (y + 1) * lin, x1 + 3, x2 - 3, 2) > 0.4)
        return false
    if (HB_ColunaBranca(bits, larg, alt, x1, y, comp) < 0.75 || HB_ColunaBranca(bits, larg, alt, x2, y, comp) < 0.75)
        return false
    if (HB_ColunaBranca(bits, larg, alt, x1 + 1, y, comp) > 0.4 || HB_ColunaBranca(bits, larg, alt, x2 - 1, y, comp) > 0.4)
        return false
    return MolduraConfere(bits, larg, alt, x1, x2, y)           ; linha de baixo e miolo escuro
}

; Quanto dessa coluna e branco? (0 a 1, da altura y + 4 ate o fim do slot)
HB_ColunaBranca(bits, larg, alt, x, y, comp) {
    n := 0, b := 0, yy := y + 4
    while (yy <= y + comp - 4 && yy < alt) {
        n++, b += Branco(NumGet(bits + (yy * larg + x) * 4, "UInt"))
        yy += 2
    }
    return n ? b / n : 0
}

; PASSO 26: numa linha branca comprida demais (cenario claro colado na moldura), acha os 2 lados do slot.
; So vale se a distancia entre eles for a medida certa (tam = de um lado ate o outro).
MolduraNoClaro(bits, larg, alt, xi, xf, y, tam) {
    ym := y + tam // 2
    if (ym >= alt)
        return -1
    lin := bits + ym * larg * 4, a := xi
    while (a + tam <= xf) {
        if (HB_Escuro(NumGet(lin + (a + 1) * 4, "UInt")) && Branco(NumGet(lin + a * 4, "UInt"))
            && Branco(NumGet(lin + (a + tam) * 4, "UInt")) && MolduraExata(bits, larg, alt, a, a + tam, y))
            return a
        a++
    }
    return -1
}

HB_Escuro(p) {
    return Max((p >> 16) & 255, (p >> 8) & 255, p & 255) < 160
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
            if (IsObject(HB_Vista))                   ; PASSO 26: lembra pra proxima vez que abrir
                IniWrite, % HB_Vista.x1 "," HB_Vista.x2 "," HB_Vista.y "," HB_Vista.w "," HB_Vista.h, %ArquivoIni%, Hotbar, Moldura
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
    local v, u, v2, nome
    IniRead, u, %ArquivoIni%, Auto, Ultima, Normal
    IniRead, v2, %ArquivoIni%, Auto, Som, 1
    SomAdaptar := (v2 = 1)
    IniRead, v2, %ArquivoIni%, Auto, Roda, 1
    RodaGrande := (v2 = 1)
    for v, nome in OrdemVaras                       ; so aceita vara que o macro conhece
        if (nome = u)
            AutoUltima := u
    Vara := AutoUltima                              ; comeca olhando do jeito da ultima vara
    IniRead, v, %ArquivoIni%, Geral, Parry, % UsarParry ? 1 : 0
    UsarParry := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, Parry2, % UsarParry2 ? 1 : 0
    UsarParry2 := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, SoulJudgement, % UsarSJ ? 1 : 0
    UsarSJ := (v = 1)
    IniRead, v, %ArquivoIni%, Geral, ConferirVara, % ConferirVara ? 1 : 0
    ConferirVara := (v = 1)
    IniRead, v, %ArquivoIni%, Hotbar, Moldura, %A_Space%    ; PASSO 26: onde a moldura da vara apareceu
    v2 := StrSplit(v, ",")
    if (v2.Length() = 5)
        HB_Lugares := [{x1: v2[1] + 0, x2: v2[2] + 0, y: v2[3] + 0, w: v2[4] + 0, h: v2[5] + 0}]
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
    if (v != "")                                    ; PASSO 20: o painel confere se o tema existe
        Tema := v
    IniRead, v, %ArquivoIni%, Geral, Imagem, %A_Space%
    TemaImagem := Trim(v)
    IniRead, v, %ArquivoIni%, Geral, Escurecer, %ImgEscurecer%
    if v is integer
        ImgEscurecer := (v < 0) ? 0 : (v > 85) ? 85 : v
    IniRead, v, %ArquivoIni%, Geral, Desfocar, % ImgDesfocar ? 1 : 0
    ImgDesfocar := (v = 1)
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
    ; PASSO 19: tempos (aba Configuracoes); valor fora do normal volta pro limite
    IniRead, v, %ArquivoIni%, Tempos, Lancar, %TempoLancar%
    if v is integer
        TempoLancar := (v < 100) ? 100 : (v > 1500) ? 1500 : v
    IniRead, v, %ArquivoIni%, Tempos, Depois, %EsperaDepois%
    if v is integer
        EsperaDepois := (v < 0) ? 0 : (v > 3000) ? 3000 : v
    IniRead, v, %ArquivoIni%, Tempos, Relancar, % Round(TempoMaxEspera / 1000)
    if v is integer
        TempoMaxEspera := ((v < 10) ? 10 : (v > 90) ? 90 : v) * 1000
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
    IniWrite, %AutoUltima%, %ArquivoIni%, Auto, Ultima
    IniWrite, % SomAdaptar ? 1 : 0, %ArquivoIni%, Auto, Som
    IniWrite, % RodaGrande ? 1 : 0, %ArquivoIni%, Auto, Roda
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
    IniWrite, %TemaImagem%, %ArquivoIni%, Geral, Imagem
    IniWrite, %ImgEscurecer%, %ArquivoIni%, Geral, Escurecer
    IniWrite, % ImgDesfocar ? 1 : 0, %ArquivoIni%, Geral, Desfocar
    IniWrite, % UsarHover ? 1 : 0, %ArquivoIni%, Geral, Destaque
    IniWrite, % UsarSundial ? 1 : 0, %ArquivoIni%, Totens, Sundial
    IniWrite, %SlotSundial%, %ArquivoIni%, Totens, SlotSundial
    IniWrite, % UsarAurora ? 1 : 0, %ArquivoIni%, Totens, Aurora
    IniWrite, %SlotAurora%, %ArquivoIni%, Totens, SlotAurora
    IniWrite, % MostrarMarcas ? 1 : 0, %ArquivoIni%, Geral, Marcadores
    IniWrite, % GravarLog ? 1 : 0, %ArquivoIni%, Geral, GravarLog
    IniWrite, % GravarFlagrantes ? 1 : 0, %ArquivoIni%, Geral, Fotos
    IniWrite, %TempoLancar%, %ArquivoIni%, Tempos, Lancar
    IniWrite, %EsperaDepois%, %ArquivoIni%, Tempos, Depois
    IniWrite, % Round(TempoMaxEspera / 1000), %ArquivoIni%, Tempos, Relancar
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

; Imagem do Windows (DIB) + "embrulho" do GDI+ nos MESMOS pixels: o GDI+ desenha direto nela e
; o Windows copia pra tela sem conversao nenhuma (rapido e sem piscar). bpp 24 = sem transparencia
; (painel), 32 = com transparencia ja "pre-multiplicada" (o jeito que janela transparente quer).
G_DIB(w, h, bpp := 32) {
    VarSetCapacity(bi, 40, 0)
    NumPut(40, bi, 0, "UInt"), NumPut(w, bi, 4, "Int"), NumPut(-h, bi, 8, "Int")   ; altura negativa = de cima pra baixo
    NumPut(1, bi, 12, "UShort"), NumPut(bpp, bi, 14, "UShort")
    bits := 0
    hbm := DllCall("CreateDIBSection", "Ptr", 0, "Ptr", &bi, "UInt", 0, "Ptr*", bits, "Ptr", 0, "UInt", 0, "Ptr")
    passo := (bpp = 24) ? ((w * 3 + 3) & ~3) : w * 4
    bmp := 0
    DllCall("gdiplus\GdipCreateBitmapFromScan0", "Int", w, "Int", h, "Int", passo, "Int", (bpp = 24) ? 0x21808 : 0xE200B
        , "Ptr", bits, "UPtr*", bmp)
    return {hbm: hbm, bits: bits, bmp: bmp}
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
        , status: "Pronto! Clica em Iniciar.", fundo: 0, arrasto: "", sliders: {}, direto: false, pagTema: 1
        , imgBase: 0, imgBaseChave: "", imgMini: 0, imgMiniChave: ""}
    Paletas := UI_Paletas()
    if (Tema = "anime")                             ; PASSO 20: o tema Anime virou o Aesthetic
        Tema := "aesthetic"
    UI_AplicarPaleta()
    for i, t in UI_ListaTemas()                     ; a galeria abre na pagina do tema atual
        if (t[1] = Tema)
            UI.pagTema := (i - 1) // 8 + 1
    for i, t in [14, 16, 18]
        UI.folhas[t] := G_BitmapDeBase64(UI_FolhaB64(t))
    ; PASSO 19: a "tela" e uma imagem do Windows (24 bits) que o GDI+ desenha direto -> sem piscar
    r := G_DIB(UI.w, UI.h, 24)
    UI.hbm := r.hbm, UI.bmp := r.bmp, UI.g := G_Graficos(UI.bmp)
    UI_FazerFundo()

    ; 0x2000000 = o fundo da janela nao pinta por cima da "tela" (era uma das causas do pisca-pisca)
    Gui, Painel:New, -Caption +MinimizeBox -DPIScale +0x2000000 +HwndPainelHwnd, FischMacro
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
    ; entrega a imagem pro controle UMA vez so; depois e so redesenhar nela e copiar pra tela
    DllCall("SendMessage", "Ptr", UI.pic, "UInt", 0x172, "Ptr", 0, "Ptr", UI.hbm, "Ptr")     ; STM_SETIMAGE
    UI.direto := (DllCall("SendMessage", "Ptr", UI.pic, "UInt", 0x173, "Ptr", 0, "Ptr", 0, "Ptr") = UI.hbm)

    ; valores salvos -> o que o painel mostra
    CtlConferir := ConferirVara ? 1 : 0, CtlParry := UsarParry ? 1 : 0, CtlParry2 := UsarParry2 ? 1 : 0
    CtlSJ := UsarSJ ? 1 : 0, CtlMarcas := MostrarMarcas ? 1 : 0, CtlLog := GravarLog ? 1 : 0
    CtlFotos := GravarFlagrantes ? 1 : 0, CtlAvisos := DiscordAvisos ? 1 : 0, CtlVigia := UsarVigia ? 1 : 0
    CtlSundial := UsarSundial ? 1 : 0, CtlAurora := UsarAurora ? 1 : 0, CtlProcurarUpdate := ProcurarUpdate ? 1 : 0
    CtlHover := UsarHover ? 1 : 0
    CtlLancar := TempoLancar, CtlDepois := EsperaDepois, CtlRelancar := Round(TempoMaxEspera / 1000)   ; PASSO 19
    CtlEscurecer := ImgEscurecer, CtlDesfocar := ImgDesfocar ? 1 : 0                                 ; PASSO 20
    CtlSomAdaptar := SomAdaptar ? 1 : 0                                                              ; PASSO 22
    CtlRodaGrande := RodaGrande ? 1 : 0                                                              ; PASSO 23
    CtlSlotVara := SlotVara, CtlSlotTroca := SlotTroca
    CtlResumo := TextoDosMinutos(ResumoMin), CtlTimer := TextoDosMinutos(TimerMin)
    CtlSlotSundial := SlotSundial, CtlSlotAurora := SlotAurora

    OnMessage(0x201, "UI_WM_LBUTTONDOWN")
    OnMessage(0x203, "UI_WM_LBUTTONDOWN")           ; clique duplo rapido conta como clique tambem
    OnMessage(0x200, "UI_WM_MOUSEMOVE")
    OnMessage(0x2A3, "UI_WM_MOUSELEAVE")
    OnMessage(0x20, "UI_WM_SETCURSOR")
    OnMessage(0x202, "UI_WM_LBUTTONUP")             ; PASSO 19: soltou o botao (fim do arrasto da bolinha)
    OnMessage(0x215, "UI_WM_CAPTURECHANGED")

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
    } else
        UI_Enfeites(g, Paleta.deco)                 ; PASSO 20: enfeites dos temas novos (temas20)
    G_Linha(g, (0x12 << 24) | (Paleta.txt & 0xFFFFFF), 0, 64.5, UI.w, 64.5)   ; linha embaixo do cabecalho
    DllCall("gdiplus\GdipDeleteGraphics", "UPtr", g)
    UI.fundo := bmp
}

; PASSO 19: qual mascote combina com a vara (HUD).
UI_Mascote(v) {
    return (v = "Oppressor") ? "uki" : (v = "Black Fairy") ? "kurone" : (v = "Halibut") ? "isana" : "koharu"
}

; Cores do tema escolhido. PASSO 20: "imagem" = Sua imagem (as cores saem da foto).
UI_AplicarPaleta() {
    global Paleta, Paletas, Tema, TemaImagem
    if (Tema = "imagem") {
        if (TemaImagem != "" && FileExist(TemaImagem)) {
            Paleta := UI_PaletaImagem(TemaImagem)
            return
        }
        Tema := "aesthetic"                         ; a foto sumiu do PC: volta pro Aesthetic
    }
    if (!Paletas.HasKey(Tema))
        Tema := "oceano"
    Paleta := Paletas[Tema]
}

; Troca de tema (aba Aparencia): refaz o fundo e as cores da caixa do Discord.
UI_TrocarTema(nome) {
    global
    local f
    Tema := nome, CtlTema := Tema
    UI_AplicarPaleta()
    UI_FazerFundo()
    Gui, Painel:Color, % UI_Hex(Paleta.bg1), % UI_Hex(Paleta.bg1)
    GuiControl, % "Painel:+c" UI_Hex(Paleta.txt), CtlDiscordURL
    UI_Cantos()
    SalvarConfig()
    UI_Desenhar()
    MiniForcar()
}

; Estrelinha de 4 pontas.
UI_Estrela(g, cor, cx, cy, r) {
    VarSetCapacity(pts, 64, 0)
    Loop, 8
    {
        a := -1.5707963 + (A_Index - 1) * 0.7853982
        q := Mod(A_Index, 2) ? r : r * 0.28
        NumPut(cx + q * Cos(a), pts, (A_Index - 1) * 8, "Float"), NumPut(cy + q * Sin(a), pts, (A_Index - 1) * 8 + 4, "Float")
    }
    b := G_Pincel(cor)
    DllCall("gdiplus\GdipFillPolygon", "UPtr", g, "UPtr", b, "Ptr", &pts, "Int", 8, "Int", 0)
    G_Apagar(b)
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
; PASSO 25: um desenho de cada vez. Pediram outro no meio? Espera esse acabar e refaz.
UI_Desenhar() {
    global UI
    if (!UI.bmp)
        return
    if (UI.desenhando) {
        UI.refazer := true
        return
    }
    UI.desenhando := true
    Loop, 3 {
        UI.refazer := false
        UI_DesenharJa()
        if (!UI.refazer)
            break
    }
    UI.desenhando := false
}

UI_DesenharJa() {
    global UI, AbaAtual, Paleta
    g := UI.g
    UI.areas := [], UI.ancora := {}, UI.sliders := {}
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
    else if (AbaAtual = "Config")
        UI_AbaConfig(g)
    else
        UI_AbaAjuda(g)
    UI_Rodape(g)
    if (UI.menu != "")
        UI_Lista(g)
    UI_Mostrar()
    UI_AjustarDiscord()
}

; Copia o desenho pra tela. PASSO 19: o controle ja tem a nossa imagem; e so copiar os pixels
; pra janela de uma vez (BitBlt) - sem trocar a imagem do controle (era isso que fazia piscar).
UI_Mostrar() {
    global UI
    if (UI.direto) {
        DllCall("gdiplus\GdipFlush", "UPtr", UI.g, "Int", 1)
        DllCall("GdiFlush")
        hdc := DllCall("GetDC", "Ptr", UI.pic, "Ptr")
        mdc := DllCall("CreateCompatibleDC", "Ptr", hdc, "Ptr")
        obm := DllCall("SelectObject", "Ptr", mdc, "Ptr", UI.hbm, "Ptr")
        DllCall("BitBlt", "Ptr", hdc, "Int", 0, "Int", 0, "Int", UI.w, "Int", UI.h, "Ptr", mdc, "Int", 0, "Int", 0, "UInt", 0x00CC0020)
        DllCall("SelectObject", "Ptr", mdc, "Ptr", obm, "Ptr")
        DllCall("DeleteDC", "Ptr", mdc)
        DllCall("ReleaseDC", "Ptr", UI.pic, "Ptr", hdc)
        DllCall("ValidateRect", "Ptr", UI.pic, "Ptr", 0)
        return
    }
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
    G_Texto(g, "Troca de vara no jogo que ele se adapta sozinho", 67, 39, 400, 16, 10.5, Paleta.dim)
    UI_Area("arrastar", 0, 0, 900, 64)              ; segurar no cabecalho arrasta a janela
    if (UpdNovo)
        UI_Botao(g, 500, 14, 156, 36, "Atualizar pra v" UpdVersao, "download", "btn:PainelAtualizar", "verde", 12.5)
    UI_Botao(g, 668, 14, 136, 36, "Iniciar", "play", "btn:PainelIniciar", "acc", 13.5)
    ; minimizar e fechar
    UI_Area("min", 816, 14, 36, 36)
    if (UI_Em("min"))
        G_RR(g, Paleta.hover, 816, 14, 36, 36, 8)
    G_Icone(g, "minus", 825, 23, 18, Paleta.mut)
    UI_Area("fechar", 852, 14, 36, 36)
    if (UI_Em("fechar"))
        G_RR(g, Paleta.perigo, 852, 14, 36, 36, 8)
    G_Icone(g, "x", 861, 23, 18, UI_Em("fechar") ? 0xFFFFFFFF : Paleta.mut)
}

UI_Menu(g) {
    global Paleta, AbaAtual, TeclaLigar, TeclaPainel
    itens := [["Vara", "fishing-rod", "Vara"], ["Minigame", "swords", "Minigame"], ["Extras", "zap", "Extras"]
        , ["Totens", "moon-star", "Totens"], ["Config", "sliders-horizontal", "Configurações"]
        , ["Aparencia", "palette", "Aparência"], ["Ajuda", "info", "Ajuda"]]
    y := 76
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
        y += 44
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
    global Paleta, Vara, CtlSlotVara, CtlSlotTroca, UI, AutoAdaptacoes, TeclaDaVara, CtlSomAdaptar, CtlRodaGrande, OrdemVaras
    UI_Titulo(g, "Vara e hotbar", "Troca de vara no jogo e pronto: o macro percebe sozinho.")
    ; ---- Automatico ----
    UI_Card(g, 212, 140, 664, 112)
    UI_Area("btn:PainelTestarAdapta", 228, 153, 36, 36)   ; PASSO 23: clica na roda = ve a animacao
    if (UI_Em("btn:PainelTestarAdapta"))
        UI_Destaque(g, 228, 153, 36, 36, (Paleta.raio > 8) ? 9 : 6), G_Icone(g, "ship-wheel", 237, 162, 18, Paleta.onAcc)
    else
        UI_Tile(g, 228, 153, "ship-wheel", 36)
    G_Texto(g, "Automático", 278, 151, 200, 22, 14, Paleta.txt, "semi")
    lt := G_Largura(g, "Automático", 14, "semi")
    G_RR(g, Paleta.accFraco, 278 + lt + 10, 153, 78, 18, 9)
    G_Texto(g, "sempre ligado", 278 + lt + 10, 153, 78, 18, 9.5, UI_CorIconeAcesa(), "semi", 1)
    G_Texto(g, "Olha o minigame que apareceu e joga do jeito daquela vara, já no primeiro peixe", 278, 172, 480, 18, 11.5, Paleta.mut, "normal", 0, true, false, true)
    ; roda grande no meio da tela e som (liga/desliga; ligar mostra uma amostra)
    for i, m in [["RodaGrande", CtlRodaGrande, "ship-wheel"], ["SomAdaptar", CtlSomAdaptar, CtlSomAdaptar ? "volume-2" : "volume-x"]] {
        x := 876 - 16 - 66 + (i - 1) * 36, id := "tgl:" m[1]
        UI_Area(id, x, 156, 30, 30)
        G_RR(g, m[2] ? Paleta.accFraco : (UI_Em(id) ? Paleta.hover : Paleta.chip), x, 156, 30, 30, 15)
        G_Borda(g, m[2] ? Paleta.accMeio : Paleta.chipBd, x, 156, 30, 30, 15)
        G_Icone(g, m[3], x + 7, 163, 16, m[2] ? UI_CorIconeAcesa() : Paleta.dim)
    }
    ; os minigames que ele conhece (o que ta em uso agora fica aceso)
    x := 228
    for i, nomeV in ["Normal", "Oppressor", "Black Fairy", "Halibut"] {
        rot := UI_NomeVara(nomeV), lt := G_Largura(g, rot, 11.5, "semi"), w := lt + 38
        if (nomeV = Vara) {
            UI_Destaque(g, x, 210, w, 28, 14)
            cor := Paleta.onAcc
        } else {
            G_RR(g, Paleta.chip, x, 210, w, 28, 14)
            G_Borda(g, Paleta.chipBd, x, 210, w, 28, 14)
            cor := Paleta.mut
        }
        G_Icone(g, UI_IconeVara(nomeV), x + 10, 216, 16, cor)
        G_Texto(g, rot, x + 30, 210, lt + 6, 28, 11.5, cor, "semi")
        x += w + 7
    }
    G_Texto(g, AutoAdaptacoes ? "adaptou " AutoAdaptacoes "x" : "", x, 210, 860 - x, 28, 11, Paleta.dim, "normal", 2, true, false, true)
    ; ---- teclas especiais: clica na tecla pra trocar ----
    UI_Linha(g, 260, 52, "keyboard", "Teclas especiais", UI.esperando ? "Aperta a tecla da " UI.esperando "... (Esc cancela)" : "Clica numa tecla pra trocar (a mesma do Fisch)")
    x := 876 - 16
    for i, nomeV in ["Black Fairy", "Oppressor"] {
        id := "tecla:" nomeV, rot := NomeCurtoTecla(TeclaDaVara[nomeV])
        if (UI.esperando = nomeV) {
            x -= 60
            UI_Area(id, x, 271, 60, 30)
            G_RR(g, Paleta.accFraco, x, 271, 60, 30, 7)
            G_Borda(g, Paleta.acc, x, 271, 60, 30, 7)
            G_Texto(g, "...", x, 268, 60, 30, 14, UI_CorIconeAcesa(), "semi", 1)
        } else {
            kw := Max(44, G_Largura(g, rot, 12, "semi") + 24), x -= kw
            UI_Area(id, x, 271, kw, 30)
            UI_Teclinha(g, x, 271, kw, 30, rot, 12)
            if (UI_Em(id))
                G_Borda(g, Paleta.acc, x, 271, kw, 30, 7)
        }
        lt := G_Largura(g, nomeV, 11, "semi"), x -= lt + 9
        G_Texto(g, nomeV, x, 271, lt + 4, 30, 11, Paleta.mut, "semi")
        x -= 16
    }
    UI_Linha(g, 320, 52, "hash", "Slot da vara", "Número da vara na hotbar")
    UI_Select(g, 876 - 16 - 96, 328, 96, 36, "", "Slot " CtlSlotVara, "SlotVara")
    UI_Linha(g, 380, 52, "repeat", "Slot de troca", "Outro item qualquer da hotbar")
    UI_Select(g, 876 - 16 - 96, 388, 96, 36, "", "Slot " CtlSlotTroca, "SlotTroca")
    UI_LinhaToggle(g, 440, 52, "scan-eye", "Conferir a vara na mão", "Olha a hotbar antes de cada lançamento", "Conferir")
}

UI_AbaMinigame(g) {
    UI_Titulo(g, "Minigame", "O que o macro faz enquanto o peixe tá no minigame.")
    UI_LinhaToggle(g, 140, 52, "shield", "Parry (Oppressor)", "Aperta a tecla especial quando a caixa acende", "Parry")
    UI_LinhaToggle(g, 198, 52, "rotate-ccw", "2º parry (Oppressor)", "Rebate a bola que volta quicando", "Parry2")
    UI_LinhaToggle(g, 256, 52, "sparkles", "Soul Judgement (Black Fairy)", "Acerta o cutelo quando a faixa chega na estrela", "SJ")
    UI_LinhaToggle(g, 314, 52, "crosshair", "Mascote e marcadores (HUD)", "Koharu, Uki, Kurone ou Isana em cima do peixe e onde o macro mira (F4)", "Marcas")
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
    return (v = "Normal") ? "Barra normal" : (v = "Halibut") ? "Halibut Harpoon" : v
}

UI_IconeVara(v) {
    return (v = "Oppressor") ? "swords" : (v = "Black Fairy") ? "sparkles" : (v = "Halibut") ? "anchor" : "fishing-rod"
}

; ---------------- PASSO 19: barrinha com bolinha de arrastar (aba Configuracoes) ----------------
; nome = Ctl (CtlLancar...), x/y = comeco do trilho (y = meio), w = largura do trilho.
UI_Slider(g, nome, x, y, w, vmin, vmax, passo, texto, rotMin, rotMax) {
    global Paleta, UI
    v := UI_LerCtl(nome)
    frac := (v - vmin) / (vmax - vmin), frac := (frac < 0) ? 0 : (frac > 1) ? 1 : frac
    id := "sld:" nome
    UI.sliders[nome] := {x: x, w: w, min: vmin, max: vmax, passo: passo}
    UI_Area(id, x - 12, y - 16, w + 24, 32)
    ativo := (UI.arrasto = nome) || UI_Em(id)
    G_RR(g, Paleta.chip, x, y - 3, w, 6, 3)
    G_Borda(g, Paleta.chipBd, x, y - 3, w, 6, 3)
    if (frac * w >= 1)
        UI_Destaque(g, x, y - 3, frac * w, 6, 3)
    kx := x + frac * w
    if (ativo)
        G_Bola(g, (0x33 << 24) | (Paleta.acc & 0xFFFFFF), kx, y, 16)
    G_Bola(g, 0x55000000, kx, y + 1.5, 9.5)          ; sombrinha
    G_Bola(g, 0xFFFFFFFF, kx, y, 9)
    G_Circulo(g, Paleta.acc, kx, y, 8, 2.4)
    G_Texto(g, rotMin, x - 4, y + 10, 120, 16, 10, Paleta.dim)
    G_Texto(g, rotMax, x + w - 116, y + 10, 120, 16, 10, Paleta.dim, "normal", 2)
    ; o valor do lado (bolinha de texto)
    G_RR(g, Paleta.accFraco, x + w + 18, y - 14, 70, 28, 14)
    G_Texto(g, texto, x + w + 18, y - 14, 70, 28, 12.5, UI_CorIconeAcesa(), "semi", 1)
}

; Arrastou a bolinha ate x (pixels da janela): acha o valor mais perto (de "passo" em "passo").
UI_SliderMover(x) {
    global UI, ImgEscurecer
    s := UI.sliders[UI.arrasto]
    if (!IsObject(s))
        return
    frac := (x - s.x) / s.w, frac := (frac < 0) ? 0 : (frac > 1) ? 1 : frac
    v := s.min + Round(frac * (s.max - s.min) / s.passo) * s.passo
    if (v != UI_LerCtl(UI.arrasto)) {
        UI_SetarCtl(UI.arrasto, v)
        if (UI.arrasto = "Escurecer") {             ; PASSO 20: escurece a foto ao vivo
            ImgEscurecer := v
            UI_FazerFundo()
        }
        UI_PedirDesenho()
    }
}

; ms -> "1,2 s" / "0,45 s"
UI_Segundos(ms) {
    if (Mod(ms, 100) = 0)
        return StrReplace(Format("{:.1f}", ms / 1000), ".", ",") " s"
    return StrReplace(Format("{:.2f}", ms / 1000), ".", ",") " s"
}

UI_AbaConfig(g) {
    global Paleta, CtlLancar, CtlDepois, CtlRelancar
    UI_Titulo(g, "Configurações", "Tempos do macro. Arrasta a bolinha (vale na hora, até rodando).")
    linhas := [["mouse-pointer-click", "Segurar o clique pra lançar", "Menos tempo = solta a vara mais rápido"]
        , ["hourglass", "Pescar de novo depois de", "Espera a animação do peixe antes de lançar"]
        , ["timer", "Relançar se nada morder em", "Puxa e lança de novo se o peixe não vier"]]
    for i, l in linhas {
        y := 140 + (i - 1) * 76
        UI_Card(g, 212, y, 664, 68)
        UI_Tile(g, 228, y + 16, l[1], 36)
        G_Texto(g, l[2], 278, y + 12, 260, 22, 14, Paleta.txt, "semi")
        G_Texto(g, l[3], 278, y + 34, 262, 26, 11, Paleta.mut, "normal", 0, false, true)
    }
    UI_Slider(g, "Lancar", 556, 140 + 30, 214, 100, 1500, 50, UI_Segundos(CtlLancar), "rápido", "forte")
    UI_Slider(g, "Depois", 556, 216 + 30, 214, 0, 3000, 100, UI_Segundos(CtlDepois), "na hora", "calmo")
    UI_Slider(g, "Relancar", 556, 292 + 30, 214, 10, 90, 5, CtlRelancar " s", "10 s", "90 s")
    UI_LinhaToggle(g, 368, 52, "sparkles", "Destaque ao passar o mouse", "Os botões acendem quando o mouse passa em cima", "Hover")
    ; dica + voltar pro padrao
    UI_Card(g, 212, 428, 664, 60)
    G_Icone(g, "lightbulb", 230, 450, 16, Paleta.tileIc)
    G_Texto(g, "Padrão: 1,0 s  •  1,0 s  •  30 s. Rápido demais o jogo pode ignorar o clique (o macro"
        . " percebe e tenta de novo); aí é só voltar um pouquinho.", 256, 428, 440, 60, 11, Paleta.mut, "normal", 0, true, true)
    UI_Botao(g, 876 - 12 - 150, 440, 150, 36, "Voltar ao padrão", "rotate-ccw", "btn:PainelTemposPadrao", "sec", 12.5)
}

; ---------------- listas que abrem ----------------
; O que tem em cada lista: [valor, rotulo, icone, explicacao, desativado]
UI_ItensDaLista(nome) {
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
    if (InStr(nome, "Slot") = 1) {           ; grade 3x3 de numeros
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
    if (InStr(nome, "Slot") = 1) {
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
    static ultCor := "", aparecendo := false
    if (AbaAtual != "Extras") {
        if (aparecendo)
            GuiControl, Painel:Hide, CtlDiscordURL
        aparecendo := false
        return
    }
    cor := 0
    DllCall("gdiplus\GdipBitmapGetPixel", "UPtr", UI.bmp, "Int", 236, "Int", 196, "UInt*", cor)
    hex := UI_Hex(cor)
    mudou := (hex != ultCor)
    if (mudou) {
        ultCor := hex
        Gui, Painel:Color, , %hex%
    }
    if (!aparecendo || mudou) {                     ; PASSO 19: so mexe na caixa quando precisa (nao pisca)
        aparecendo := true
        GuiControl, Painel:Show, CtlDiscordURL
        DllCall("SetWindowPos", "Ptr", UI.edit, "Ptr", 0, "Int", 0, "Int", 0, "Int", 0, "Int", 0, "UInt", 0x13)
        DllCall("InvalidateRect", "Ptr", UI.edit, "Ptr", 0, "Int", 1)
    }
}

; ---------------- mouse ----------------
UI_DaJanela(hwnd) {
    global PainelHwnd, UI
    return (hwnd = PainelHwnd || hwnd = UI.pic)
}

UI_WM_LBUTTONDOWN(wParam, lParam, msg, hwnd) {
    global PainelHwnd, UI
    if (!UI_DaJanela(hwnd))
        return
    x := lParam & 0xFFFF, y := (lParam >> 16) & 0xFFFF
    id := UI_AcharArea(x, y)
    if (id = "arrastar") {                          ; segura no cabecalho: arrasta a janela
        PostMessage, 0xA1, 2, , , ahk_id %PainelHwnd%
        return
    }
    if (SubStr(id, 1, 4) = "sld:" && UI.menu = "") {   ; PASSO 19: pegou a bolinha (ou clicou no trilho)
        UI.arrasto := SubStr(id, 5)
        DllCall("SetCapture", "Ptr", PainelHwnd)    ; continua recebendo o mouse mesmo fora da janela
        UI_SliderMover(x)
        UI_PedirDesenho()
        return
    }
    UI_Clique(id)
}

; Soltou o botao: se tava arrastando a bolinha, vale o valor e salva.
UI_WM_LBUTTONUP(wParam, lParam, msg, hwnd) {
    global UI
    if (UI.arrasto = "")
        return
    UI_FimArrasto()
}

UI_WM_CAPTURECHANGED(wParam, lParam, msg, hwnd) {
    global UI
    if (UI.arrasto != "")
        UI_FimArrasto(false)
}

UI_FimArrasto(soltar := true) {
    global UI
    UI.arrasto := ""
    if (soltar)
        DllCall("ReleaseCapture")
    Gosub, PainelOpcao                              ; aplica no macro e salva no .ini
    UI_PedirDesenho()
}

UI_WM_MOUSEMOVE(wParam, lParam, msg, hwnd) {
    global UI, PainelHwnd, UsarHover
    static rastreando := false
    if (UI.arrasto != "" && UI_DaJanela(hwnd)) {    ; arrastando a bolinha
        x := lParam & 0xFFFF
        if (x > 0x7FFF)                             ; mouse a esquerda da janela (numero negativo)
            x -= 0x10000
        UI_SliderMover(x)
        return
    }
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
    if (UI.esperando && SubStr(id, 1, 6) != "tecla:")   ; tava esperando uma tecla: clicou fora, cancela
        UI_PararTecla()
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
        if (resto = "Desfocar")                     ; PASSO 20: refaz o fundo com a foto
            UI_FazerFundo()
        if (resto = "SomAdaptar" && CtlSomAdaptar)  ; PASSO 22: ligou o som -> toca uma amostra
            TocarSomAdaptou()
        if (resto = "RodaGrande" && CtlRodaGrande)  ; PASSO 23: ligou a roda -> mostra uma amostra
            RodaIniciar()
        UI_Desenhar()
    } else if (tipo = "sel") {
        UI.menu := resto
        UI_Desenhar()
    } else if (tipo = "tema") {
        if (resto = "imagem" && (TemaImagem = "" || !FileExist(TemaImagem))) {
            UI_AcaoLabel := "PainelEscolherImagem"   ; ainda nao tem foto: abre pra escolher
            SetTimer, UI_RodarAcao, -1
        } else
            UI_TrocarTema(resto)
    } else if (tipo = "pag") {                      ; PASSO 20: paginas da galeria de temas
        p := Ceil(UI_ListaTemas().Length() / 8)
        UI.pagTema := Mod(UI.pagTema - 1 + resto + p, p) + 1
        UI_Desenhar()
    } else if (tipo = "tecla") {
        p := UI.esperando                           ; resto = a vara dona da tecla
        if (p)
            UI_PararTecla()
        if (p != resto)
            UI_ComecarTecla(resto)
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
UI_ComecarTecla(qualVara) {
    global UI, UI_Hook
    UI.esperando := qualVara, UI.espT := A_TickCount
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
    teclaVara := UI.esperando
    UI_PararTecla()                                 ; Esc, tempo esgotado ou pegou a tecla
    if (teclaNova != "" && teclaVara) {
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
    else if (Paleta.deco != "fluent")
        G_RRDegrade(g, (0x24 << 24) | (Paleta.acc & 0xFFFFFF), (0x10 << 24) | (Paleta.acc2 & 0xFFFFFF), 0, 0, MiniW, MiniH, 16)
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
        , hover: 0x0DFFFFFF, tint: 0x0F4CC2FF, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["oceano"] := {bg1: 0xFF041321, bg2: 0xFF073247, deco: "oceano", navSel: 0x17FFFFFF, navTxt: 0xFFFFFFFF
        , navMut: 0xFF8FB3C4, card: 0x0EFFFFFF, cardBd: 0x21FFFFFF, cardHi: 0x1AFFFFFF, vidro: 1
        , tile: 0x243EE6D0, tileIc: 0xFF5EF2DF, txt: 0xFFF2FBFF, mut: 0xFF8FB3C4, dim: 0xFF5F8496
        , acc: 0xFF2FD3E0, acc2: 0xFF2F8CFF, onAcc: 0xFF03202B, accFraco: 0x242FD3E0, accMeio: 0x8C2FD3E0
        , chip: 0x12FFFFFF, chipBd: 0x1AFFFFFF, chipTxt: 0xFFD7EEF7, segBg: 0x38000000, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF03202B, logo1: 0xFF2FD3E0, logo2: 0xFF2F8CFF, logoIc: 0xFF03202B
        , statusBg: 0x40000000, mono: 0xFFBFE6F2, menuBg: 0xFF0B2A3C, menuBd: 0x29FFFFFF, miniBg: 0xFF062235
        , hover: 0x0FFFFFFF, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["neon"] := {bg1: 0xFF0D0B13, bg2: 0xFF0A090F, deco: "neon", navSel: 0x24A855F7, navTxt: 0xFFFFFFFF
        , navMut: 0xFF8E86A3, card: 0xFF15121D, cardBd: 0xFF2A2338, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29A855F7, tileIc: 0xFFC084FC, txt: 0xFFF5F3FF, mut: 0xFF8E86A3, dim: 0xFF625B75
        , acc: 0xFFA855F7, acc2: 0xFFEC4899, onAcc: 0xFFFFFFFF, accFraco: 0x24A855F7, accMeio: 0x8CA855F7
        , chip: 0xFF1E1A29, chipBd: 0xFF2C2540, chipTxt: 0xFFD9D4E8, segBg: 0xFF0F0D16, brilho: 1, raio: 10
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFFA855F7, logo2: 0xFFEC4899, logoIc: 0xFFFFFFFF
        , statusBg: 0xFF100E17, mono: 0xFFD9D4E8, menuBg: 0xFF17131F, menuBd: 0xFF2E2640, miniBg: 0xFF100E17
        , hover: 0x12C084FC, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["aesthetic"] := {bg1: 0xFF2A2150, bg2: 0xFF7A4A80, deco: "aesthetic", navSel: 0x29FFB3D1
        , navTxt: 0xFFFFF4FB, navMut: 0xFFE1C9EC, card: 0x6B160F2C, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF
        , vidro: 1, tile: 0x29FFB3D1, tileIc: 0xFFFFC7DD, txt: 0xFFFFF4FB, mut: 0xFFE1C9EC, dim: 0xFFB39AC6
        , acc: 0xFFFFB3D1, acc2: 0xFFC9A7FF, onAcc: 0xFF2A1640, accFraco: 0x24FFB3D1, accMeio: 0x8CFFB3D1
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFFFF4FB, segBg: 0x40000000, brilho: 1, raio: 14
        , toggleWin: 0, btnTxt: 0xFF2A1640, logo1: 0xFFFFB3D1, logo2: 0xFFC9A7FF, logoIc: 0xFF2A1640
        , statusBg: 0x47000000, mono: 0xFFF4E5F6, menuBg: 0xFF1E1638, menuBd: 0x24FFFFFF, miniBg: 0xFF1E1638
        , hover: 0x0FFFF4FB, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["synthwave"] := {bg1: 0xFF190A2C, bg2: 0xFF2C0F46, deco: "synthwave", navSel: 0x29FF4FD8
        , navTxt: 0xFFFDF0FF, navMut: 0xFFC3A6E0, card: 0x9E1E0C36, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF
        , vidro: 1, tile: 0x29FF4FD8, tileIc: 0xFFFF4FD8, txt: 0xFFFDF0FF, mut: 0xFFC3A6E0, dim: 0xFF886FA1
        , acc: 0xFFFF4FD8, acc2: 0xFF36F9F6, onAcc: 0xFF1A0B2E, accFraco: 0x24FF4FD8, accMeio: 0x8CFF4FD8
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFFDF0FF, segBg: 0x40000000, brilho: 1, raio: 8
        , toggleWin: 0, btnTxt: 0xFF1A0B2E, logo1: 0xFFFF4FD8, logo2: 0xFF36F9F6, logoIc: 0xFF1A0B2E
        , statusBg: 0x47000000, mono: 0xFFE9D6F4, menuBg: 0xFF150826, menuBd: 0x24FFFFFF, miniBg: 0xFF150826
        , hover: 0x0FFDF0FF, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["sakura"] := {bg1: 0xFF2E1828, bg2: 0xFF140A12, deco: "sakura", navSel: 0x29FF8FB8, navTxt: 0xFFFFF0F6
        , navMut: 0xFFD7A9BE, card: 0x992A1724, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF, vidro: 1
        , tile: 0x29FF8FB8, tileIc: 0xFFFF8FB8, txt: 0xFFFFF0F6, mut: 0xFFD7A9BE, dim: 0xFF9C768A
        , acc: 0xFFFF8FB8, acc2: 0xFFFFC2D9, onAcc: 0xFF3A1027, accFraco: 0x24FF8FB8, accMeio: 0x8CFF8FB8
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFFFF0F6, segBg: 0x40000000, brilho: 0, raio: 14
        , toggleWin: 0, btnTxt: 0xFF3A1027, logo1: 0xFFFF8FB8, logo2: 0xFFFFC2D9, logoIc: 0xFF3A1027
        , statusBg: 0x47000000, mono: 0xFFF1D7E2, menuBg: 0xFF1C0E18, menuBd: 0x24FFFFFF, miniBg: 0xFF1C0E18
        , hover: 0x0FFFF0F6, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["galaxia"] := {bg1: 0xFF0C0B22, bg2: 0xFF04040E, deco: "galaxia", navSel: 0x298C7BFF, navTxt: 0xFFEEF0FF
        , navMut: 0xFFA3A5D3, card: 0x80121232, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF, vidro: 1
        , tile: 0x298C7BFF, tileIc: 0xFF8C7BFF, txt: 0xFFEEF0FF, mut: 0xFFA3A5D3, dim: 0xFF6E6F95
        , acc: 0xFF8C7BFF, acc2: 0xFFFF6EC7, onAcc: 0xFFFFFFFF, accFraco: 0x248C7BFF, accMeio: 0x8C8C7BFF
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFEEF0FF, segBg: 0x40000000, brilho: 1, raio: 12
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFF8C7BFF, logo2: 0xFFFF6EC7, logoIc: 0xFFFFFFFF
        , statusBg: 0x47000000, mono: 0xFFD4D6F0, menuBg: 0xFF08081A, menuBd: 0x24FFFFFF, miniBg: 0xFF08081A
        , hover: 0x0FEEF0FF, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["aurora"] := {bg1: 0xFF071822, bg2: 0xFF07101C, deco: "aurora", navSel: 0x293DFFB0, navTxt: 0xFFE8FFF8
        , navMut: 0xFF8DB8B0, card: 0x8C0E2230, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF, vidro: 1
        , tile: 0x293DFFB0, tileIc: 0xFF3DFFB0, txt: 0xFFE8FFF8, mut: 0xFF8DB8B0, dim: 0xFF5E807E
        , acc: 0xFF3DFFB0, acc2: 0xFF8C6BFF, onAcc: 0xFF04261A, accFraco: 0x243DFFB0, accMeio: 0x8C3DFFB0
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFE8FFF8, segBg: 0x40000000, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF04261A, logo1: 0xFF3DFFB0, logo2: 0xFF8C6BFF, logoIc: 0xFF04261A
        , statusBg: 0x47000000, mono: 0xFFC8E6DF, menuBg: 0xFF06131C, menuBd: 0x24FFFFFF, miniBg: 0xFF06131C
        , hover: 0x0FE8FFF8, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["por_do_sol"] := {bg1: 0xFF3A2448, bg2: 0xFF8A4652, deco: "sol", navSel: 0x29F5AD8C, navTxt: 0xFFFFF3EC
        , navMut: 0xFFE2BDB5, card: 0x73221530, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF, vidro: 1
        , tile: 0x29F5AD8C, tileIc: 0xFFF5AD8C, txt: 0xFFFFF3EC, mut: 0xFFE2BDB5, dim: 0xFFA7878F
        , acc: 0xFFF5AD8C, acc2: 0xFFEC745C, onAcc: 0xFF3A1A12, accFraco: 0x24F5AD8C, accMeio: 0x8CF5AD8C
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFFFF3EC, segBg: 0x40000000, brilho: 0, raio: 14
        , toggleWin: 0, btnTxt: 0xFF3A1A12, logo1: 0xFFF5AD8C, logo2: 0xFFEC745C, logoIc: 0xFF3A1A12
        , statusBg: 0x47000000, mono: 0xFFF5E0D9, menuBg: 0xFF2A1A34, menuBd: 0x24FFFFFF, miniBg: 0xFF2A1A34
        , hover: 0x0FFFF3EC, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["pastel"] := {bg1: 0xFFFBF4FB, bg2: 0xFFE9DDF6, deco: "pastel", navSel: 0x2EB07FE0, navTxt: 0xFF3B2E4A
        , navMut: 0xFF7E6E92, card: 0xB8FFFFFF, cardBd: 0x1F000000, cardHi: 0x00FFFFFF, vidro: 1
        , tile: 0x33B07FE0, tileIc: 0xFF9B65D6, txt: 0xFF3B2E4A, mut: 0xFF7E6E92, dim: 0xFFA99BBB
        , acc: 0xFFB07FE0, acc2: 0xFFF29BBE, onAcc: 0xFFFFFFFF, accFraco: 0x24B07FE0, accMeio: 0x8CB07FE0
        , chip: 0x0F000000, chipBd: 0x1F000000, chipTxt: 0xFF3B2E4A, segBg: 0x0F000000, brilho: 0, raio: 14
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFFB07FE0, logo2: 0xFFF29BBE, logoIc: 0xFFFFFFFF
        , statusBg: 0x0F000000, mono: 0xFF524463, menuBg: 0xFFF6EEFA, menuBd: 0x24000000, miniBg: 0xFFF6EEFA
        , hover: 0x0F3B2E4A, tint: 0, claro: 1, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["catppuccin"] := {bg1: 0xFF1E1E2E, bg2: 0xFF181825, deco: "liso", navSel: 0x29CBA6F7, navTxt: 0xFFCDD6F4
        , navMut: 0xFFA6ADC8, card: 0xFF313244, cardBd: 0xFF45475A, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29CBA6F7, tileIc: 0xFFCBA6F7, txt: 0xFFCDD6F4, mut: 0xFFA6ADC8, dim: 0xFF7F849C
        , acc: 0xFFCBA6F7, acc2: 0xFFF5C2E7, onAcc: 0xFF14121C, accFraco: 0x24CBA6F7, accMeio: 0x8CCBA6F7
        , chip: 0xFF3A3C4F, chipBd: 0xFF47495D, chipTxt: 0xFFCDD6F4, segBg: 0xFF272738, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFCBA6F7, logo2: 0xFFF5C2E7, logoIc: 0xFF14121C
        , statusBg: 0xFF282839, mono: 0xFFBFC8E5, menuBg: 0xFF2D2E40, menuBd: 0x24FFFFFF, miniBg: 0xFF161622
        , hover: 0x0FCDD6F4, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["dracula"] := {bg1: 0xFF282A36, bg2: 0xFF21222C, deco: "liso", navSel: 0x29BD93F9, navTxt: 0xFFF8F8F2
        , navMut: 0xFFB6BAD6, card: 0xFF343746, cardBd: 0xFF44475A, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29BD93F9, tileIc: 0xFFBD93F9, txt: 0xFFF8F8F2, mut: 0xFFB6BAD6, dim: 0xFF6272A4
        , acc: 0xFFBD93F9, acc2: 0xFFFF79C6, onAcc: 0xFF14121C, accFraco: 0x24BD93F9, accMeio: 0x8CBD93F9
        , chip: 0xFF404350, chipBd: 0xFF4F525E, chipTxt: 0xFFF8F8F2, segBg: 0xFF2D303D, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFBD93F9, logo2: 0xFFFF79C6, logoIc: 0xFF14121C
        , statusBg: 0xFF2E303E, mono: 0xFFE1E2E8, menuBg: 0xFF323443, menuBd: 0x24FFFFFF, miniBg: 0xFF1E2028
        , hover: 0x0FF8F8F2, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["tokyo"] := {bg1: 0xFF1A1B26, bg2: 0xFF16161E, deco: "liso", navSel: 0x297AA2F7, navTxt: 0xFFC0CAF5
        , navMut: 0xFF9AA5CE, card: 0xFF24283B, cardBd: 0xFF2F3549, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x297AA2F7, tileIc: 0xFF7AA2F7, txt: 0xFFC0CAF5, mut: 0xFF9AA5CE, dim: 0xFF565F89
        , acc: 0xFF7AA2F7, acc2: 0xFFBB9AF7, onAcc: 0xFF14121C, accFraco: 0x247AA2F7, accMeio: 0x8C7AA2F7
        , chip: 0xFF2D3246, chipBd: 0xFF3A3F55, chipTxt: 0xFFC0CAF5, segBg: 0xFF1E212F, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFF7AA2F7, logo2: 0xFFBB9AF7, logoIc: 0xFF14121C
        , statusBg: 0xFF1F2230, mono: 0xFFB3BDE7, menuBg: 0xFF222537, menuBd: 0x24FFFFFF, miniBg: 0xFF14141C
        , hover: 0x0FC0CAF5, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["nord"] := {bg1: 0xFF2E3440, bg2: 0xFF272C36, deco: "liso", navSel: 0x2988C0D0, navTxt: 0xFFECEFF4
        , navMut: 0xFFC2CAD8, card: 0xFF3B4252, cardBd: 0xFF4C566A, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x2988C0D0, tileIc: 0xFF88C0D0, txt: 0xFFECEFF4, mut: 0xFFC2CAD8, dim: 0xFF7B8698
        , acc: 0xFF88C0D0, acc2: 0xFF81A1C1, onAcc: 0xFF2E3440, accFraco: 0x2488C0D0, accMeio: 0x8C88C0D0
        , chip: 0xFF464C5C, chipBd: 0xFF545A69, chipTxt: 0xFFECEFF4, segBg: 0xFF343A48, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF2E3440, logo1: 0xFF88C0D0, logo2: 0xFF81A1C1, logoIc: 0xFF2E3440
        , statusBg: 0xFF343B49, mono: 0xFFDDE2EA, menuBg: 0xFF383F4E, menuBd: 0x24FFFFFF, miniBg: 0xFF222730
        , hover: 0x0FECEFF4, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["rose_pine"] := {bg1: 0xFF191724, bg2: 0xFF15131F, deco: "liso", navSel: 0x29EBBCBA, navTxt: 0xFFE0DEF4
        , navMut: 0xFF908CAA, card: 0xFF1F1D2E, cardBd: 0xFF26233A, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29EBBCBA, tileIc: 0xFFEBBCBA, txt: 0xFFE0DEF4, mut: 0xFF908CAA, dim: 0xFF6E6A86
        , acc: 0xFFEBBCBA, acc2: 0xFFC4A7E7, onAcc: 0xFF14121C, accFraco: 0x24EBBCBA, accMeio: 0x8CEBBCBA
        , chip: 0xFF2B293A, chipBd: 0xFF3A384A, chipTxt: 0xFFE0DEF4, segBg: 0xFF1C1A28, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFEBBCBA, logo2: 0xFFC4A7E7, logoIc: 0xFF14121C
        , statusBg: 0xFF1C1A29, mono: 0xFFC4C1DA, menuBg: 0xFF1E1C2C, menuBd: 0x24FFFFFF, miniBg: 0xFF13111B
        , hover: 0x0FE0DEF4, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["gruvbox"] := {bg1: 0xFF282828, bg2: 0xFF1D2021, deco: "liso", navSel: 0x29FABD2F, navTxt: 0xFFEBDBB2
        , navMut: 0xFFBDAE93, card: 0xFF32302F, cardBd: 0xFF504945, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29FABD2F, tileIc: 0xFFFABD2F, txt: 0xFFEBDBB2, mut: 0xFFBDAE93, dim: 0xFF928374
        , acc: 0xFFFABD2F, acc2: 0xFFFE8019, onAcc: 0xFF14121C, accFraco: 0x24FABD2F, accMeio: 0x8CFABD2F
        , chip: 0xFF3D3A37, chipBd: 0xFF4C4841, chipTxt: 0xFFEBDBB2, segBg: 0xFF2C2C2B, brilho: 0, raio: 8
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFFABD2F, logo2: 0xFFFE8019, logoIc: 0xFF14121C
        , statusBg: 0xFF2D2C2C, mono: 0xFFDBCBA7, menuBg: 0xFF302E2E, menuBd: 0x24FFFFFF, miniBg: 0xFF1E1E1E
        , hover: 0x0FEBDBB2, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["everforest"] := {bg1: 0xFF2D353B, bg2: 0xFF232A2E, deco: "liso", navSel: 0x29A7C080, navTxt: 0xFFD3C6AA
        , navMut: 0xFF9DA9A0, card: 0xFF343F44, cardBd: 0xFF475258, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29A7C080, tileIc: 0xFFA7C080, txt: 0xFFD3C6AA, mut: 0xFF9DA9A0, dim: 0xFF7A8478
        , acc: 0xFFA7C080, acc2: 0xFF83C092, onAcc: 0xFF14121C, accFraco: 0x24A7C080, accMeio: 0x8CA7C080
        , chip: 0xFF3E474A, chipBd: 0xFF4A5252, chipTxt: 0xFFD3C6AA, segBg: 0xFF303A3F, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFA7C080, logo2: 0xFF83C092, logoIc: 0xFF14121C
        , statusBg: 0xFF303A40, mono: 0xFFC0BCA6, menuBg: 0xFF333D42, menuBd: 0x24FFFFFF, miniBg: 0xFF22282C
        , hover: 0x0FD3C6AA, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["kanagawa"] := {bg1: 0xFF1F1F28, bg2: 0xFF16161D, deco: "ondas", navSel: 0x297E9CD8, navTxt: 0xFFDCD7BA
        , navMut: 0xFFA6A69C, card: 0xFF2A2A37, cardBd: 0xFF363646, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x297E9CD8, tileIc: 0xFF7E9CD8, txt: 0xFFDCD7BA, mut: 0xFFA6A69C, dim: 0xFF727169
        , acc: 0xFF7E9CD8, acc2: 0xFFD27E99, onAcc: 0xFFFFFFFF, accFraco: 0x247E9CD8, accMeio: 0x8C7E9CD8
        , chip: 0xFF35343F, chipBd: 0xFF434249, chipTxt: 0xFFDCD7BA, segBg: 0xFF24242F, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFF7E9CD8, logo2: 0xFFD27E99, logoIc: 0xFFFFFFFF
        , statusBg: 0xFF242430, mono: 0xFFC9C6B0, menuBg: 0xFF282834, menuBd: 0x24FFFFFF, miniBg: 0xFF17171E
        , hover: 0x0FDCD7BA, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["matrix"] := {bg1: 0xFF03100A, bg2: 0xFF000000, deco: "matrix", navSel: 0x2900FF66, navTxt: 0xFFD7FFE0
        , navMut: 0xFF62C47B, card: 0xFF06160C, cardBd: 0xFF0F2D18, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x2900FF66, tileIc: 0xFF00FF66, txt: 0xFFD7FFE0, mut: 0xFF62C47B, dim: 0xFF2F7A41
        , acc: 0xFF00FF66, acc2: 0xFF00C853, onAcc: 0xFF14121C, accFraco: 0x2400FF66, accMeio: 0x8C00FF66
        , chip: 0xFF132419, chipBd: 0xFF23372A, chipTxt: 0xFFD7FFE0, segBg: 0xFF04130B, brilho: 0, raio: 6
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFF00FF66, logo2: 0xFF00C853, logoIc: 0xFF14121C
        , statusBg: 0xFF04130B, mono: 0xFFAEEABD, menuBg: 0xFF05150C, menuBd: 0x24FFFFFF, miniBg: 0xFF020C08
        , hover: 0x0FD7FFE0, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["midnight"] := {bg1: 0xFF000000, bg2: 0xFF000000, deco: "liso", navSel: 0x295B8CFF, navTxt: 0xFFFFFFFF
        , navMut: 0xFF9A9AA2, card: 0xFF0E0E11, cardBd: 0xFF1E1E24, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x295B8CFF, tileIc: 0xFF5B8CFF, txt: 0xFFFFFFFF, mut: 0xFF9A9AA2, dim: 0xFF5E5E66
        , acc: 0xFF5B8CFF, acc2: 0xFF8B5BFF, onAcc: 0xFFFFFFFF, accFraco: 0x245B8CFF, accMeio: 0x8C5B8CFF
        , chip: 0xFF1C1C1F, chipBd: 0xFF303032, chipTxt: 0xFFFFFFFF, segBg: 0xFF060608, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFF5B8CFF, logo2: 0xFF8B5BFF, logoIc: 0xFFFFFFFF
        , statusBg: 0xFF070708, mono: 0xFFDCDCDE, menuBg: 0xFF0B0B0E, menuBd: 0x24FFFFFF, miniBg: 0xFF000000
        , hover: 0x0FFFFFFF, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["cafe"] := {bg1: 0xFF1E1612, bg2: 0xFF15100D, deco: "liso", navSel: 0x29D9A066, navTxt: 0xFFF3E6D8
        , navMut: 0xFFC9AE94, card: 0xFF2A201A, cardBd: 0xFF3D2E24, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x29D9A066, tileIc: 0xFFD9A066, txt: 0xFFF3E6D8, mut: 0xFFC9AE94, dim: 0xFF8C735E
        , acc: 0xFFD9A066, acc2: 0xFFB26E4B, onAcc: 0xFF14121C, accFraco: 0x24D9A066, accMeio: 0x8CD9A066
        , chip: 0xFF362C25, chipBd: 0xFF463C35, chipTxt: 0xFFF3E6D8, segBg: 0xFF231A16, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFFD9A066, logo2: 0xFFB26E4B, logoIc: 0xFF14121C
        , statusBg: 0xFF241B16, mono: 0xFFE4D2C0, menuBg: 0xFF281E18, menuBd: 0x24FFFFFF, miniBg: 0xFF16100E
        , hover: 0x0FF3E6D8, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["latte"] := {bg1: 0xFFEFF1F5, bg2: 0xFFE6E9EF, deco: "liso", navSel: 0x2E8839EF, navTxt: 0xFF4C4F69
        , navMut: 0xFF6C6F85, card: 0xFFFFFFFF, cardBd: 0xFFCCD0DA, cardHi: 0x00FFFFFF, vidro: 0
        , tile: 0x338839EF, tileIc: 0xFF8839EF, txt: 0xFF4C4F69, mut: 0xFF6C6F85, dim: 0xFF9CA0B0
        , acc: 0xFF8839EF, acc2: 0xFFEA76CB, onAcc: 0xFFFFFFFF, accFraco: 0x248839EF, accMeio: 0x8C8839EF
        , chip: 0xFFF4F4F6, chipBd: 0xFFE6E6EA, chipTxt: 0xFF4C4F69, segBg: 0xFFF8F8F9, brilho: 0, raio: 12
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFF8839EF, logo2: 0xFFEA76CB, logoIc: 0xFFFFFFFF
        , statusBg: 0xFFF8F8F9, mono: 0xFF575A73, menuBg: 0xFFFAFBFC, menuBd: 0x24000000, miniBg: 0xFFF7F8FA
        , hover: 0x0F4C4F69, tint: 0, claro: 1, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["carmesim"] := {bg1: 0xFF140607, bg2: 0xFF080304, deco: "carmesim", navSel: 0x29FF2E4D
        , navTxt: 0xFFFFF1F1, navMut: 0xFFCFA2A4, card: 0xFF1C0B0D, cardBd: 0xFF3A1418, cardHi: 0x00FFFFFF
        , vidro: 0, tile: 0x29FF2E4D, tileIc: 0xFFFF2E4D, txt: 0xFFFFF1F1, mut: 0xFFCFA2A4, dim: 0xFF7E5557
        , acc: 0xFFFF2E4D, acc2: 0xFFFF7A45, onAcc: 0xFFFFFFFF, accFraco: 0x24FF2E4D, accMeio: 0x8CFF2E4D
        , chip: 0xFF2A191B, chipBd: 0xFF3C2B2D, chipTxt: 0xFFFFF1F1, segBg: 0xFF18080A, brilho: 1, raio: 8
        , toggleWin: 0, btnTxt: 0xFFFFFFFF, logo1: 0xFFFF2E4D, logo2: 0xFFFF7A45, logoIc: 0xFFFFFFFF
        , statusBg: 0xFF18080A, mono: 0xFFEED5D6, menuBg: 0xFF1A0A0C, menuBd: 0x24FFFFFF, miniBg: 0xFF0F0405
        , hover: 0x0FFFF1F1, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    p["imagem"] := {bg1: 0xFF101014, bg2: 0xFF08080A, deco: "imagem", navSel: 0x298AB4F8, navTxt: 0xFFFFFFFF
        , navMut: 0xFFD6D6DE, card: 0x66000000, cardBd: 0x24FFFFFF, cardHi: 0x12FFFFFF, vidro: 1
        , tile: 0x298AB4F8, tileIc: 0xFF8AB4F8, txt: 0xFFFFFFFF, mut: 0xFFD6D6DE, dim: 0xFFA4A4B0
        , acc: 0xFF8AB4F8, acc2: 0xFFC58AF8, onAcc: 0xFF14121C, accFraco: 0x248AB4F8, accMeio: 0x8C8AB4F8
        , chip: 0x0FFFFFFF, chipBd: 0x1FFFFFFF, chipTxt: 0xFFFFFFFF, segBg: 0x40000000, brilho: 1, raio: 12
        , toggleWin: 0, btnTxt: 0xFF14121C, logo1: 0xFF8AB4F8, logo2: 0xFFC58AF8, logoIc: 0xFF14121C
        , statusBg: 0x47000000, mono: 0xFFF1F1F3, menuBg: 0xFF111116, menuBd: 0x24FFFFFF, miniBg: 0xFF111116
        , hover: 0x0FFFFFFF, tint: 0, claro: 0, ok: 0xFF3DDC84, aviso: 0xFFF5C451, parado: 0xFF6B7385
        , perigo: 0xFFE81123}
    return p
}

; ordem da galeria de temas: [chave, nome, frase]
UI_ListaTemas() {
    l := []
    l.Push(["aesthetic", "Aesthetic", "Lo-fi, entardecer e nuvens"])
    l.Push(["synthwave", "Synthwave", "Retrô anos 80, sol e grade"])
    l.Push(["sakura", "Sakura", "Cerejeira à noite"])
    l.Push(["galaxia", "Galáxia", "Nebulosa e estrelas"])
    l.Push(["aurora", "Aurora", "Luzes do norte"])
    l.Push(["por_do_sol", "Pôr do sol", "Laranja e roxo de verão"])
    l.Push(["pastel", "Pastel", "Clarinho, lilás e rosa"])
    l.Push(["imagem", "Sua imagem", "Foto do seu PC"])
    l.Push(["fluent", "Fluent", "Estilo Windows 11"])
    l.Push(["oceano", "Oceano", "Vidro fosco e ondas"])
    l.Push(["neon", "Neon", "Escuro com brilho"])
    l.Push(["catppuccin", "Catppuccin", "Mocha, tons pastel"])
    l.Push(["dracula", "Dracula", "Roxo e rosa clássico"])
    l.Push(["tokyo", "Tokyo Night", "Azul da madrugada"])
    l.Push(["nord", "Nord", "Gelo do ártico"])
    l.Push(["rose_pine", "Rosé Pine", "Pinho e rosé"])
    l.Push(["gruvbox", "Gruvbox", "Retrô quentinho"])
    l.Push(["everforest", "Everforest", "Floresta calma"])
    l.Push(["kanagawa", "Kanagawa", "A grande onda"])
    l.Push(["matrix", "Matrix", "Hacker, verde no preto"])
    l.Push(["midnight", "Midnight", "Preto total (AMOLED)"])
    l.Push(["cafe", "Café", "Marrom quentinho"])
    l.Push(["latte", "Latte", "Claro e suave"])
    l.Push(["carmesim", "Carmesim", "Gamer, preto e vermelho"])
    return l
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
        m["sliders-horizontal"] := 39
        m["hourglass"] := 40
        m["anchor"] := 41
        m["chevron-left"] := 42
        m["chevron-right"] := 43
        m["image"] := 44
        m["image-plus"] := 45
        m["contrast"] := 46
        m["droplet"] := 47
        m["ship-wheel"] := 48
        m["volume-2"] := 49
        m["volume-x"] := 50
    }
    return m
}

; folha de icones (PNG branco com transparencia) de cada tamanho, em base64
UI_FolhaB64(tam) {
    s := ""
    if (tam = 14) {
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
    }
    if (tam = 16) {
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "+dQTFB6V9ZyGQ0BL77tt5n7x9U/tbadSLSYH/buE974YM55DXrec5+wVgBJ+q/27myDFOfw4WeuP6Zyr5Xhp8uMJPcUDEBrTyhnTxa/Nyb8ktIoKVE9xLtDnNFM9lQru4L3/3qZzFZXZ3vtmSOhuxzYCP9b5C3jvWyXqdgwqdYSr+zvzcmG7AdqACB8w/ZROefcmTGl2uJPgIQr9X/Xel8pgLFgwG+S+tFaWb7dBe+7CYlIPUbnOPQJljsVd/XDv/cBM4fWD/OC9RyGwFVSRI7qWfWgqPdB40cf9Gh35IeVIj8zx1DjhmcE84inGeYXyhSy2KGCgfV/apk/J89PeB6e2tdPjRyIzPTM4rJdxLmEn9kesQ7xt3/ZFSFCNdeeP2JafEj1Y+IMFR0kov8aVnHOExGIMQFme4hjifz9PaVXv/W+nPuhCr3YP5qZXitMPlUScc5/cRtCPWNbLggULFixYsGDBggULFixYsGDBggULFixYsGDBggULFixYsODIxZ8B/g3H7nW83jQAAAAASUVORK5CYII="
    }
    if (tam = 18) {
        s .= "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"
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

; PASSO 19: botao "Voltar ao padrao" da aba Configuracoes.
PainelTemposPadrao:
    CtlLancar := 1000, CtlDepois := 1000, CtlRelancar := 30
    EsperaExtra := 0
    Gosub, PainelOpcao
    UI_Desenhar()
    Status("Tempos de volta pro padrão.")
return

; Trocou a tecla especial de uma vara (teclaVara = qual vara, teclaNova = a tecla).
PainelTecla:
    TeclaDaVara[teclaVara] := teclaNova
    TeclaParry := TeclaDaVara[Vara]
    SalvarConfig()
    Status("Tecla especial da " teclaVara ": " NomeCurtoTecla(teclaNova))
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
    TempoLancar := CtlLancar, EsperaDepois := CtlDepois, TempoMaxEspera := CtlRelancar * 1000   ; PASSO 19
    ImgEscurecer := CtlEscurecer, ImgDesfocar := CtlDesfocar                                     ; PASSO 20
    SomAdaptar := CtlSomAdaptar                                                                  ; PASSO 22
    RodaGrande := CtlRodaGrande                                                                  ; PASSO 23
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

; ============================================================
;  TEMAS (PASSO 20) - galeria de temas, enfeites de fundo e "Sua imagem"
; ============================================================
; As cores de cada tema vem do UI_Paletas() (gerado). Aqui ficam os enfeites desenhados no fundo
; (nuvens e lua do Aesthetic, sol e grade do Synthwave, galho de cerejeira do Sakura, aurora...),
; a galeria da aba Aparencia (8 temas por pagina) e o tema "Sua imagem": qualquer foto do PC
; vira o fundo (cortada pra caber, escurecida e, se quiser, desfocada) e a cor de destaque sai
; da propria foto.

; ---------------- enfeites ----------------
UI_Enfeites(g, deco) {
    if (deco = "aesthetic")
        UI_EnfAesthetic(g)
    else if (deco = "synthwave")
        UI_EnfSynthwave(g)
    else if (deco = "sakura")
        UI_EnfSakura(g)
    else if (deco = "galaxia")
        UI_EnfGalaxia(g)
    else if (deco = "aurora")
        UI_EnfAurora(g)
    else if (deco = "sol")
        UI_EnfSol(g)
    else if (deco = "pastel")
        UI_EnfPastel(g)
    else if (deco = "ondas")
        UI_EnfOndas(g)
    else if (deco = "matrix")
        UI_EnfMatrix(g)
    else if (deco = "carmesim")
        UI_EnfCarmesim(g)
    else if (deco = "imagem")
        UI_EnfImagem(g)
    else
        UI_EnfLiso(g)
}

UI_Rgb(cor) {
    return cor & 0xFFFFFF
}

; luzinhas das cores do tema (o basico de todo tema)
UI_EnfLiso(g) {
    global Paleta
    G_Luz(g, ((Paleta.claro ? 0x40 : 0x2E) << 24) | UI_Rgb(Paleta.acc), 860, 20, 420)
    G_Luz(g, ((Paleta.claro ? 0x30 : 0x1E) << 24) | UI_Rgb(Paleta.acc2), 60, 640, 420)
}

; pontinhos de estrela (sempre no mesmo lugar: semente fixa)
UI_Estrelas(g, n, ymax, semente, cor := 0xFFFFFF) {
    Random, , %semente%
    Loop, %n%
    {
        Random, bx, 0.0, 900.0
        Random, by, 0.0, %ymax%
        Random, br, 0.5, 1.5
        Random, al, 40, 160
        G_Bola(g, (al << 24) | cor, bx, by, br)
    }
}

UI_Brilhos(g, n, semente, cor := 0xFFFFFF, amin := 60, amax := 140) {
    Random, , %semente%
    Loop, %n%
    {
        Random, bx, 220.0, 890.0
        Random, by, 70.0, 630.0
        Random, br, 3.0, 6.5
        Random, al, %amin%, %amax%
        UI_Estrela(g, (al << 24) | cor, bx, by, br)
    }
}

; nuvem fofinha: varias bolas num caminho so (a parte que sobrepoe nao fica mais escura)
UI_Nuvem(g, cx, cy, s, cor) {
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 1, "UPtr*", p)
    for i, b in [[-62, 10, 30], [-28, -10, 40], [16, -20, 48], [60, -2, 36], [0, 12, 40], [-96, 22, 22], [98, 18, 24]]
        DllCall("gdiplus\GdipAddPathEllipse", "UPtr", p, "Float", cx + (b[1] - b[3]) * s, "Float", cy + (b[2] - b[3]) * s
            , "Float", 2 * b[3] * s, "Float", 2 * b[3] * s)
    br := G_Pincel(cor)
    DllCall("gdiplus\GdipFillPath", "UPtr", g, "UPtr", br, "UPtr", p)
    G_Apagar(br, 0, p)
}

; lua minguante (um circulo com outro "recortado")
UI_Lua(g, cx, cy, r, cor) {
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 0, "UPtr*", p)
    DllCall("gdiplus\GdipAddPathEllipse", "UPtr", p, "Float", cx - r * 0.45, "Float", cy - r * 1.2, "Float", 2 * r * 0.95, "Float", 2 * r * 0.95)
    DllCall("gdiplus\GdipSetClipPath", "UPtr", g, "UPtr", p, "Int", 4)   ; 4 = tudo menos esse circulo
    G_Bola(g, cor, cx, cy, r)
    DllCall("gdiplus\GdipResetClip", "UPtr", g)
    G_Apagar(0, 0, p)
}

; petala (gotinha) girada no angulo pedido, sem girar o "papel" inteiro
UI_Petala(g, cx, cy, t, ang, cor) {
    pts := [[0, -t], [t * 0.95, -t * 0.55], [t * 0.7, t * 0.85], [0, t], [-t * 0.7, t * 0.85], [-t * 0.95, -t * 0.55], [0, -t]]
    co := Cos(ang * 0.0174533), se := Sin(ang * 0.0174533)
    VarSetCapacity(buf, 56, 0)
    for i, q in pts {
        NumPut(cx + q[1] * co - q[2] * se, buf, (i - 1) * 8, "Float")
        NumPut(cy + q[1] * se + q[2] * co, buf, (i - 1) * 8 + 4, "Float")
    }
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 0, "UPtr*", p)
    DllCall("gdiplus\GdipAddPathBeziers", "UPtr", p, "Ptr", &buf, "Int", 7)
    br := G_Pincel(cor)
    DllCall("gdiplus\GdipFillPath", "UPtr", g, "UPtr", br, "UPtr", p)
    G_Apagar(br, 0, p)
}

; florzinha de 5 petalas
UI_Flor(g, cx, cy, r, cor, miolo) {
    Loop, 5
    {
        a := (A_Index - 1) * 1.2566371 - 1.5707963
        G_Bola(g, cor, cx + r * 0.55 * Cos(a), cy + r * 0.55 * Sin(a), r * 0.55)
    }
    G_Bola(g, miolo, cx, cy, r * 0.28)
}

UI_EnfAesthetic(g) {
    global Paleta
    G_Luz(g, 0x66FFB8A8, 760, 150, 320)           ; brilho pessego atras da lua
    G_Luz(g, 0x48FF8FC8, 420, 720, 560)           ; horizonte rosa
    G_Luz(g, 0x30A98BFF, 100, 110, 380)           ; lilas
    UI_Estrelas(g, 70, 430, 23)
    UI_Brilhos(g, 7, 29)
    G_Luz(g, 0x50FFF1E6, 790, 140, 90)
    UI_Lua(g, 790, 140, 32, 0xF2FFF3EA)
    UI_Nuvem(g, 640, 610, 1.35, 0x22FFFFFF)
    UI_Nuvem(g, 150, 575, 1.0, 0x1EFFE4F2)
    UI_Nuvem(g, 875, 470, 0.8, 0x18FFFFFF)
    UI_Nuvem(g, 420, 250, 0.65, 0x10FFFFFF)
    UI_Nuvem(g, 560, 70, 0.55, 0x12FFE4F2)
}

UI_EnfSynthwave(g) {
    global Paleta
    hz := 430, cx := 700, cy := 318, r := 118
    UI_Estrelas(g, 90, 400, 31)
    G_Luz(g, 0x80FF4FD8, cx, hz, 440)
    ; sol com as listras "cortadas" (e escondido abaixo do horizonte)
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 0, "UPtr*", p)
    Loop, 6
    {
        k := A_Index - 1, y := cy + 14 + k * 17
        DllCall("gdiplus\GdipAddPathRectangle", "UPtr", p, "Float", cx - r - 2, "Float", y, "Float", 2 * r + 4, "Float", 3 + k * 1.6)
    }
    DllCall("gdiplus\GdipAddPathRectangle", "UPtr", p, "Float", 0, "Float", hz, "Float", 900, "Float", 640 - hz)
    DllCall("gdiplus\GdipSetClipPath", "UPtr", g, "UPtr", p, "Int", 4)
    b := G_PincelDegrade(cx - r, cy - r, 2 * r, 2 * r, 0xFFFFE66D, 0xFFFF4FD8, true)
    DllCall("gdiplus\GdipFillEllipse", "UPtr", g, "UPtr", b, "Float", cx - r, "Float", cy - r, "Float", 2 * r, "Float", 2 * r)
    DllCall("gdiplus\GdipResetClip", "UPtr", g)
    G_Apagar(b, 0, p)
    ; chao em grade (perspectiva)
    c := G_Caneta(0x66FF4FD8, 1.2)
    k := 1
    Loop {
        y := hz + 3 * k * k
        if (y > 640)
            break
        DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", 0, "Float", y, "Float", 900, "Float", y)
        k++
    }
    i := -16
    while (i <= 16) {
        DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", cx + i * 7, "Float", hz, "Float", cx + i * 90, "Float", 640)
        i++
    }
    G_Apagar(0, c)
    G_Linha(g, 0xCCFF7BE5, 0, hz, 900, hz, 2)
    G_Luz(g, 0x3036F9F6, 120, 90, 300)
}

UI_EnfSakura(g) {
    global Paleta
    G_Luz(g, 0x50FF8FB8, 820, 80, 380)
    G_Luz(g, 0x34FFC2D9, 100, 620, 420)
    UI_Estrelas(g, 30, 640, 41, 0xFFE4F0)
    ; galho la em cima, na direita
    c := G_Caneta(0xFF1C0F19, 7)
    DllCall("gdiplus\GdipSetPenStartCap", "UPtr", c, "Int", 2), DllCall("gdiplus\GdipSetPenEndCap", "UPtr", c, "Int", 2)
    DllCall("gdiplus\GdipDrawBezier", "UPtr", g, "UPtr", c, "Float", 910, "Float", 26, "Float", 820, "Float", 50
        , "Float", 740, "Float", 58, "Float", 640, "Float", 104)
    DllCall("gdiplus\GdipSetPenWidth", "UPtr", c, "Float", 4)
    DllCall("gdiplus\GdipDrawBezier", "UPtr", g, "UPtr", c, "Float", 770, "Float", 56, "Float", 745, "Float", 40
        , "Float", 725, "Float", 26, "Float", 700, "Float", 22)
    DllCall("gdiplus\GdipDrawBezier", "UPtr", g, "UPtr", c, "Float", 700, "Float", 78, "Float", 690, "Float", 96
        , "Float", 670, "Float", 120, "Float", 650, "Float", 132)
    G_Apagar(0, c)
    for i, f in [[905, 30, 9], [868, 40, 8], [830, 52, 10], [792, 56, 8], [760, 50, 9], [728, 28, 8], [700, 22, 7]
        , [742, 64, 7], [705, 76, 9], [668, 92, 8], [640, 104, 9], [660, 126, 7], [884, 22, 6], [812, 38, 6]]
        UI_Flor(g, f[1], f[2], f[3], 0xF2FFB3CF, 0xFFFFE6A8)
    Random, , 47
    Loop, 20                                        ; petalas caindo
    {
        Random, bx, 0.0, 900.0
        Random, by, 120.0, 640.0
        Random, t, 4.0, 7.5
        Random, ang, 0.0, 360.0
        Random, al, 60, 140
        UI_Petala(g, bx, by, t, ang, (al << 24) | 0xFFB7D2)
    }
}

UI_EnfGalaxia(g) {
    global Paleta
    G_Luz(g, (0x55 << 24) | UI_Rgb(Paleta.acc), 640, 220, 380)
    G_Luz(g, (0x42 << 24) | UI_Rgb(Paleta.acc2), 300, 430, 340)
    G_Luz(g, 0x3236C3FF, 800, 540, 300)
    G_Luz(g, 0x308C7BFF, 140, 110, 260)
    G_Luz(g, 0x1CFFFFFF, 520, 300, 170)
    UI_Estrelas(g, 170, 640, 53)
    UI_Brilhos(g, 14, 59, 0xFFFFFF, 80, 170)
}

UI_EnfAurora(g) {
    global Paleta
    UI_Estrelas(g, 70, 640, 61)
    cores := [UI_Rgb(Paleta.acc), 0x2FE3D0, UI_Rgb(Paleta.acc2)]
    for k, cor in cores {
        n := 47, base := 100 + (k - 1) * 55
        VarSetCapacity(pts, n * 8, 0)
        Loop, %n%
        {
            x := (A_Index - 1) * 20
            NumPut(x, pts, (A_Index - 1) * 8, "Float")
            NumPut(base + 34 * Sin(x / 150 + k * 1.7) + 14 * Sin(x / 61 + k * 2.3), pts, (A_Index - 1) * 8 + 4, "Float")
        }
        for j, lin in [[80, 0x08], [46, 0x10], [22, 0x1C], [7, 0x3A]] {
            c := G_Caneta((lin[2] << 24) | cor, lin[1])
            DllCall("gdiplus\GdipDrawCurve", "UPtr", g, "UPtr", c, "Ptr", &pts, "Int", n)
            G_Apagar(0, c)
        }
    }
    G_Luz(g, (0x22 << 24) | UI_Rgb(Paleta.acc), 450, 700, 500)
}

UI_EnfSol(g) {
    global Paleta
    hz := 596
    UI_Estrelas(g, 26, 220, 67, 0xFFE9DC)
    G_Luz(g, 0x80F5AD8C, 760, hz, 420)
    G_Luz(g, 0x40EC745C, 200, hz, 380)
    p := 0
    DllCall("gdiplus\GdipCreatePath", "Int", 0, "UPtr*", p)
    DllCall("gdiplus\GdipAddPathRectangle", "UPtr", p, "Float", 0, "Float", hz, "Float", 900, "Float", 640 - hz)
    DllCall("gdiplus\GdipSetClipPath", "UPtr", g, "UPtr", p, "Int", 4)
    b := G_PincelDegrade(690, 520, 140, 140, 0xF2FFE3BE, 0xF2EC745C, true)
    DllCall("gdiplus\GdipFillEllipse", "UPtr", g, "UPtr", b, "Float", 690, "Float", 526, "Float", 140, "Float", 140)
    DllCall("gdiplus\GdipResetClip", "UPtr", g)
    G_Apagar(b, 0, p)
    G_Linha(g, 0x66FFD9C2, 0, hz, 900, hz, 1.5)
    c := G_Caneta(0x8C2A1A34, 1.6)                 ; passarinhos
    for i, v in [[300, 150, 9], [326, 138, 7], [350, 160, 6], [520, 110, 8]] {
        DllCall("gdiplus\GdipDrawBezier", "UPtr", g, "UPtr", c, "Float", v[1] - v[3], "Float", v[2] - v[3] * 0.3, "Float", v[1] - v[3] * 0.5
            , "Float", v[2] - v[3] * 0.6, "Float", v[1] - 1, "Float", v[2] - v[3] * 0.2, "Float", v[1], "Float", v[2])
        DllCall("gdiplus\GdipDrawBezier", "UPtr", g, "UPtr", c, "Float", v[1], "Float", v[2], "Float", v[1] + 1, "Float", v[2] - v[3] * 0.2
            , "Float", v[1] + v[3] * 0.5, "Float", v[2] - v[3] * 0.6, "Float", v[1] + v[3], "Float", v[2] - v[3] * 0.3)
    }
    G_Apagar(0, c)
    UI_Nuvem(g, 180, 470, 0.9, 0x14FFE3D6)
}

UI_EnfPastel(g) {
    global Paleta
    G_Luz(g, 0x80F7C6D9, 830, 70, 400)
    G_Luz(g, 0x70D8B7EA, 90, 610, 430)
    G_Luz(g, 0x55BDEBDD, 520, 680, 320)
    G_Luz(g, 0x40FFE7B8, 120, 60, 260)
    UI_Brilhos(g, 9, 71, 0xB07FE0, 70, 140)
    Random, , 73
    Loop, 40
    {
        Random, bx, 0.0, 900.0
        Random, by, 0.0, 640.0
        Random, br, 1.0, 2.2
        Random, al, 40, 90
        G_Bola(g, (al << 24) | 0xC9A5EE, bx, by, br)
    }
}

UI_EnfOndas(g) {
    global Paleta
    UI_EnfLiso(g)
    Loop, 9
    {
        k := A_Index - 1, yb := 492 + k * 17, n := 92
        VarSetCapacity(pts, n * 8, 0)
        Loop, %n%
        {
            x := (A_Index - 1) * 10
            NumPut(x, pts, (A_Index - 1) * 8, "Float")
            NumPut(yb + 7 * Sin(x / 64 + k * 1.1) + 3 * Sin(x / 23 + k), pts, (A_Index - 1) * 8 + 4, "Float")
        }
        c := G_Caneta(((0x0E + 4 * Mod(k, 3)) << 24) | UI_Rgb(Paleta.acc), 1.4)
        DllCall("gdiplus\GdipDrawCurve", "UPtr", g, "UPtr", c, "Ptr", &pts, "Int", n)
        G_Apagar(0, c)
    }
}

UI_EnfMatrix(g) {
    global Paleta
    G_Luz(g, 0x2200FF66, 450, 320, 520)
    chars := "0123456789ABCDEFXZ$#%&@*+=<>"
    Random, , 79
    col := 0
    while (col < 37) {
        Random, x, -4, 4
        x += col * 25
        Random, y0, -300, 420
        Random, n, 6, 22
        Random, al, 22, 60
        t := ""
        Loop, %n%
        {
            Random, q, 1, % StrLen(chars)
            t .= SubStr(chars, q, 1) "`n"
        }
        G_Texto(g, t, x, y0, 20, n * 16 + 20, 11, (al << 24) | 0x00FF66, "mono", 1, false)
        Random, q, 1, % StrLen(chars)
        G_Texto(g, SubStr(chars, q, 1), x, y0 + n * 15.2, 20, 20, 11, ((al * 3 > 255) ? 0xFF000000 : (al * 3) << 24) | 0xB8FFCC, "mono", 1, false)
        col++
    }
}

UI_EnfCarmesim(g) {
    global Paleta
    G_Luz(g, 0x55FF2E4D, 880, 0, 460)
    G_Luz(g, 0x30FF7A45, 0, 640, 420)
    c := G_Caneta(0x0AFF2E4D, 2)
    x := 0
    while (x < 1560) {
        DllCall("gdiplus\GdipDrawLine", "UPtr", g, "UPtr", c, "Float", x, "Float", 0, "Float", x - 640, "Float", 640)
        x += 22
    }
    G_Apagar(0, c)
}

; ---------------- "Sua imagem" ----------------
; Fundo com a foto: cortada pra cobrir a janela; desfocada (reduz e amplia) se quiser; depois
; escurece pro texto aparecer. A foto "base" fica guardada (mexer no Escurecer e instantaneo).
UI_EnfImagem(g) {
    global UI, Paleta, TemaImagem, ImgEscurecer, ImgDesfocar
    chave := TemaImagem "|" ImgDesfocar
    if (UI.imgBaseChave != chave) {
        if (UI.imgBase)
            DllCall("gdiplus\GdipDisposeImage", "UPtr", UI.imgBase)
        UI.imgBase := UI_FotoBase(TemaImagem, ImgDesfocar), UI.imgBaseChave := chave
    }
    if (!UI.imgBase) {
        UI_EnfLiso(g)
        return
    }
    DllCall("gdiplus\GdipDrawImageRectI", "UPtr", g, "UPtr", UI.imgBase, "Int", 0, "Int", 0, "Int", UI.w, "Int", UI.h)
    b := G_Pincel((Round(ImgEscurecer * 2.55) << 24) | 0x05050A)
    DllCall("gdiplus\GdipFillRectangle", "UPtr", g, "UPtr", b, "Float", 0, "Float", 0, "Float", UI.w, "Float", UI.h)
    G_Apagar(b)
    b := G_PincelDegrade(0, 0, 320, UI.h, 0x60000000, 0x00000000)        ; menu da esquerda mais escuro
    DllCall("gdiplus\GdipFillRectangle", "UPtr", g, "UPtr", b, "Float", 0, "Float", 0, "Float", 320, "Float", UI.h)
    G_Apagar(b)
    b := G_PincelDegrade(0, 0, UI.w, 90, 0x50000000, 0x00000000, true)   ; cabecalho
    DllCall("gdiplus\GdipFillRectangle", "UPtr", g, "UPtr", b, "Float", 0, "Float", 0, "Float", UI.w, "Float", 90)
    G_Apagar(b)
}

; A foto ja cortada no tamanho da janela (e desfocada, se pedir). 0 = nao abriu.
UI_FotoBase(arq, desfocar) {
    global UI
    img := UI_AbrirImagem(arq)
    if (!img)
        return 0
    iw := 0, ih := 0
    DllCall("gdiplus\GdipGetImageWidth", "UPtr", img, "UInt*", iw)
    DllCall("gdiplus\GdipGetImageHeight", "UPtr", img, "UInt*", ih)
    esc := Max(UI.w / iw, UI.h / ih), dw := iw * esc, dh := ih * esc
    out := G_NovoBitmap(UI.w, UI.h), go := G_Graficos(out)
    DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", go, "Int", 7)
    if (desfocar) {
        sw := 150, sh := Round(150 * UI.h / UI.w), k := sw / UI.w
        p := G_NovoBitmap(sw, sh), gp := G_Graficos(p)
        DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", gp, "Int", 7)
        DllCall("gdiplus\GdipDrawImageRect", "UPtr", gp, "UPtr", img, "Float", (UI.w - dw) / 2 * k, "Float", (UI.h - dh) / 2 * k
            , "Float", dw * k, "Float", dh * k)
        DllCall("gdiplus\GdipDeleteGraphics", "UPtr", gp)
        DllCall("gdiplus\GdipDrawImageRect", "UPtr", go, "UPtr", p, "Float", -3, "Float", -3, "Float", UI.w + 6, "Float", UI.h + 6)
        DllCall("gdiplus\GdipDisposeImage", "UPtr", p)
    } else
        DllCall("gdiplus\GdipDrawImageRect", "UPtr", go, "UPtr", img, "Float", (UI.w - dw) / 2, "Float", (UI.h - dh) / 2, "Float", dw, "Float", dh)
    DllCall("gdiplus\GdipDeleteGraphics", "UPtr", go)
    DllCall("gdiplus\GdipDisposeImage", "UPtr", img)
    return out
}

UI_AbrirImagem(arq) {
    if (arq = "" || !FileExist(arq))
        return 0
    img := 0
    DllCall("gdiplus\GdipCreateBitmapFromFile", "WStr", arq, "UPtr*", img)
    if (img) {
        w := 0
        DllCall("gdiplus\GdipGetImageWidth", "UPtr", img, "UInt*", w)
        if (w < 2) {
            DllCall("gdiplus\GdipDisposeImage", "UPtr", img)
            img := 0
        }
    }
    return img
}

; Cor de destaque tirada da foto: media das cores mais "vivas" (as cinzentas quase nao contam).
UI_CorDaImagem(arq) {
    img := UI_AbrirImagem(arq)
    if (!img)
        return [0xFF8AB4F8, 0xFFC58AF8]
    p := G_NovoBitmap(24, 24), gp := G_Graficos(p)
    DllCall("gdiplus\GdipDrawImageRectI", "UPtr", gp, "UPtr", img, "Int", 0, "Int", 0, "Int", 24, "Int", 24)
    DllCall("gdiplus\GdipDeleteGraphics", "UPtr", gp)
    DllCall("gdiplus\GdipDisposeImage", "UPtr", img)
    sx := 0, sy := 0, sw := 0, ss := 0
    Loop, 24
    {
        y := A_Index - 1
        Loop, 24
        {
            c := 0
            DllCall("gdiplus\GdipBitmapGetPixel", "UPtr", p, "Int", A_Index - 1, "Int", y, "UInt*", c)
            r := (c >> 16) & 255, gg := (c >> 8) & 255, b := c & 255
            mx := Max(r, gg, b), mn := Min(r, gg, b)
            if (mx = mn || mx < 40)
                continue
            s := (mx - mn) / mx, v := mx / 255
            if (mx = r)
                h := 60 * Mod((gg - b) / (mx - mn) + 6, 6)
            else if (mx = gg)
                h := 60 * ((b - r) / (mx - mn) + 2)
            else
                h := 60 * ((r - gg) / (mx - mn) + 4)
            w := s * s * v
            sx += w * Cos(h * 0.0174533), sy += w * Sin(h * 0.0174533), sw += w, ss += s * w
        }
    }
    DllCall("gdiplus\GdipDisposeImage", "UPtr", p)
    if (sw < 0.4)                                   ; foto quase sem cor (preto e branco)
        return [0xFFB8C2D6, 0xFF8E9BB5]
    h := UI_ATan2(sy, sx) * 57.29578, sat := ss / sw
    sat := (sat < 0.42) ? 0.42 : (sat > 0.78) ? 0.78 : sat
    return [UI_HSV(h, sat, 0.98), UI_HSV(h + 38, sat * 0.9, 0.95)]
}

UI_ATan2(y, x) {
    if (x > 0)
        return ATan(y / x)
    if (x < 0)
        return ATan(y / x) + ((y >= 0) ? 3.14159265 : -3.14159265)
    return (y > 0) ? 1.5707963 : (y < 0) ? -1.5707963 : 0
}

UI_HSV(h, s, v) {
    h := Mod(Mod(h, 360) + 360, 360) / 60, i := Floor(h), f := h - i
    p := v * (1 - s), q := v * (1 - s * f), t := v * (1 - s * (1 - f))
    c := (i = 0) ? [v, t, p] : (i = 1) ? [q, v, p] : (i = 2) ? [p, v, t] : (i = 3) ? [p, q, v] : (i = 4) ? [t, p, v] : [v, p, q]
    return 0xFF000000 | (Round(c[1] * 255) << 16) | (Round(c[2] * 255) << 8) | Round(c[3] * 255)
}

; Paleta do tema "Sua imagem": a base de vidro escuro + as cores da foto.
UI_PaletaImagem(arq) {
    global Paletas
    static cache := {}
    if (!cache.HasKey(arq))
        cache[arq] := UI_CorDaImagem(arq)
    c := cache[arq], acc := c[1], acc2 := c[2], rgb := acc & 0xFFFFFF
    p := Paletas["imagem"].Clone()
    p.acc := acc, p.acc2 := acc2, p.tileIc := acc, p.tile := 0x33000000 | rgb
    p.accFraco := 0x24000000 | rgb, p.accMeio := 0x8C000000 | rgb, p.navSel := 0x2E000000 | rgb
    p.logo1 := acc, p.logo2 := acc2
    lum := 0.2126 * ((acc >> 16) & 255) + 0.7152 * ((acc >> 8) & 255) + 0.0722 * (acc & 255)
    p.onAcc := p.btnTxt := p.logoIc := (lum > 150) ? 0xFF14121C : 0xFFFFFFFF
    return p
}

; ---------------- galeria (aba Aparencia) ----------------
UI_AbaAparencia(g) {
    global Paleta, Paletas, Tema, UI, TemaImagem, CtlEscurecer, CtlDesfocar
    UI_Titulo(g, "Aparência", "Escolhe o visual do macro (muda na hora).")
    lista := UI_ListaTemas(), nPag := Ceil(lista.Length() / 8)
    if (UI.pagTema < 1 || UI.pagTema > nPag)
        UI.pagTema := 1
    ; paginas: < 1/3 >
    for i, b in [[774, "pag:-1", "chevron-left"], [848, "pag:1", "chevron-right"]] {
        UI_Area(b[2], b[1], 80, 28, 28)
        G_RR(g, UI_Em(b[2]) ? Paleta.accFraco : Paleta.chip, b[1], 80, 28, 28, 14)
        G_Borda(g, Paleta.chipBd, b[1], 80, 28, 28, 14)
        G_Icone(g, b[3], b[1] + 6, 86, 16, Paleta.txt)
    }
    G_Texto(g, UI.pagTema " / " nPag, 802, 80, 46, 28, 11.5, Paleta.mut, "semi", 1)
    cw := (664 - 3 * 10) / 4, ch := 140
    Loop, 8
    {
        idx := (UI.pagTema - 1) * 8 + A_Index
        if (idx > lista.Length())
            break
        col := Mod(A_Index - 1, 4), lin := (A_Index - 1) // 4
        UI_CartaoTema(g, lista[idx], 212 + col * (cw + 10), 140 + lin * (ch + 10), cw, ch)
    }
    ; linha de baixo: ajustes da foto (no tema Sua imagem) ou a dica
    UI_Card(g, 212, 440, 664, 48)
    if (Tema = "imagem") {
        G_Icone(g, "contrast", 228, 456, 16, Paleta.tileIc)
        G_Texto(g, "Escurecer", 252, 440, 90, 48, 12.5, Paleta.txt, "semi")
        UI_Slider(g, "Escurecer", 338, 464, 150, 0, 85, 5, CtlEscurecer "%", "", "")
        UI_Area("tgl:Desfocar", 586, 444, 160, 40)
        G_Icone(g, "droplet", 590, 456, 16, Paleta.tileIc)
        G_Texto(g, "Desfocar", 614, 440, 70, 48, 12.5, Paleta.txt, "semi")
        UI_Toggle(g, 690, 464 - UI_AlturaToggle() / 2, CtlDesfocar)
        UI_Botao(g, 876 - 12 - 104, 446, 104, 36, "Trocar", "image", "btn:PainelEscolherImagem", "sec", 12.5)
    } else {
        G_Icone(g, "image-plus", 228, 456, 16, Paleta.tileIc)
        G_Texto(g, "Em ""Sua imagem"" você usa qualquer foto do seu PC como fundo do macro.", 254, 440, 460, 48, 11.5, Paleta.mut
            , "normal", 0, true, false, true)
        UI_Botao(g, 876 - 12 - 140, 446, 140, 36, "Escolher foto", "image", "btn:PainelEscolherImagem", "sec", 12.5)
    }
}

UI_CartaoTema(g, it, x, y, w, h) {
    global Paleta, Paletas, Tema
    k := it[1], id := "tema:" k, sel := (k = Tema)
    UI_Area(id, x, y, w, h)
    UI_Card(g, x, y, w, h)
    mx := x + 9, my := y + 9, mw := Floor(w - 18), mh := 80
    if (k = "imagem")
        UI_MiniImagem(g, mx, my, mw, mh)
    else
        UI_MiniTema(g, Paletas[k], mx, my, mw, mh)
    G_Texto(g, it[2], x + 12, y + 95, w - 40, 20, 13, Paleta.txt, "semi", 0, true, false, true)
    G_Texto(g, it[3], x + 12, y + 115, w - 22, 16, 10.5, Paleta.mut, "normal", 0, true, false, true)
    if (sel) {
        G_Borda(g, Paleta.acc, x, y, w, h, Paleta.raio, 2)
        G_Bola(g, Paleta.acc, x + w - 20, y + 105, 8)
        G_Icone(g, "check", x + w - 27, y + 98, 14, Paleta.onAcc)
    } else if (UI_Em(id))
        G_Borda(g, Paleta.accMeio, x, y, w, h, Paleta.raio, 1.5)
}

; Miniatura de um tema (fundo, menu, cartoezinhos e chavinhas).
UI_MiniTema(g, th, x, y, w, h) {
    G_RRDegrade(g, th.bg1, th.bg2, x, y, w, h, 7, true)
    p := G_CaminhoRR(x, y, w, h, 7)
    DllCall("gdiplus\GdipSetClipPath", "UPtr", g, "UPtr", p, "Int", 1)   ; 1 = so dentro da miniatura
    G_Luz(g, (0x55 << 24) | (th.acc & 0xFFFFFF), x + w - 10, y + 6, 46)
    G_Luz(g, (0x40 << 24) | (th.acc2 & 0xFFFFFF), x + 6, y + h, 40)
    DllCall("gdiplus\GdipResetClip", "UPtr", g)
    G_Apagar(0, 0, p)
    G_RR(g, (0xE6 << 24) | (th.txt & 0xFFFFFF), x + 8, y + 8, 26, 5, 2.5)
    G_RRDegrade(g, th.acc, th.acc2, x + 8, y + 22, 24, 7, 3.5)
    G_RR(g, (0x80 << 24) | (th.navMut & 0xFFFFFF), x + 8, y + 35, 24, 6, 3)
    G_RR(g, (0x80 << 24) | (th.navMut & 0xFFFFFF), x + 8, y + 47, 24, 6, 3)
    Loop, 3
    {
        j := A_Index - 1, cy := y + 20 + j * 19
        G_RR(g, ((th.card >> 24) >= 0xF0) ? th.card : (th.card | 0x30000000), x + 40, cy, w - 48, 15, 4)
        G_RR(g, (0xB3 << 24) | (th.txt & 0xFFFFFF), x + 46, cy + 5, 26, 4, 2)
        G_RRDegrade(g, th.acc, th.acc2, x + w - 24, cy + 4, 14, 7, 3.5)
    }
}

; Miniatura da "Sua imagem": a propria foto (ou o convite pra escolher uma).
UI_MiniImagem(g, x, y, w, h) {
    global UI, Paleta, TemaImagem
    if (TemaImagem != "" && FileExist(TemaImagem)) {
        if (UI.imgMiniChave != TemaImagem "|" w) {
            if (UI.imgMini)
                DllCall("gdiplus\GdipDisposeImage", "UPtr", UI.imgMini)
            UI.imgMini := 0, UI.imgMiniChave := TemaImagem "|" w
            img := UI_AbrirImagem(TemaImagem)
            if (img) {
                iw := 0, ih := 0
                DllCall("gdiplus\GdipGetImageWidth", "UPtr", img, "UInt*", iw)
                DllCall("gdiplus\GdipGetImageHeight", "UPtr", img, "UInt*", ih)
                esc := Max(w / iw, h / ih)
                UI.imgMini := G_NovoBitmap(w, h), gm := G_Graficos(UI.imgMini)
                DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", gm, "Int", 7)
                DllCall("gdiplus\GdipDrawImageRect", "UPtr", gm, "UPtr", img, "Float", (w - iw * esc) / 2, "Float", (h - ih * esc) / 2
                    , "Float", iw * esc, "Float", ih * esc)
                DllCall("gdiplus\GdipDeleteGraphics", "UPtr", gm)
                DllCall("gdiplus\GdipDisposeImage", "UPtr", img)
            }
        }
        if (UI.imgMini) {
            p := G_CaminhoRR(x, y, w, h, 7)
            DllCall("gdiplus\GdipSetClipPath", "UPtr", g, "UPtr", p, "Int", 1)
            DllCall("gdiplus\GdipDrawImageRectI", "UPtr", g, "UPtr", UI.imgMini, "Int", x, "Int", y, "Int", w, "Int", h)
            DllCall("gdiplus\GdipResetClip", "UPtr", g)
            G_Apagar(0, 0, p)
            return
        }
    }
    G_RR(g, Paleta.chip, x, y, w, h, 7)
    c := G_Caneta(Paleta.accMeio, 1.4)
    DllCall("gdiplus\GdipSetPenDashStyle", "UPtr", c, "Int", 1)
    p := G_CaminhoRR(x + 0.5, y + 0.5, w - 1, h - 1, 7)
    DllCall("gdiplus\GdipDrawPath", "UPtr", g, "UPtr", c, "UPtr", p)
    G_Apagar(0, c, p)
    G_Icone(g, "image-plus", x + w / 2 - 9, y + 20, 18, UI_CorIconeAcesa())
    G_Texto(g, "Escolher foto", x, y + 44, w, 18, 11, Paleta.mut, "semi", 1)
}

; Botao "Escolher foto"/"Trocar": abre a janelinha de escolher arquivo.
PainelEscolherImagem:
    Gui, Painel:+OwnDialogs
    FileSelectFile, ArqEscolhido, 3, %A_MyDocuments%, Escolhe uma foto pro fundo do macro, Imagens (*.png; *.jpg; *.jpeg; *.bmp; *.gif)
    if (ErrorLevel || ArqEscolhido = "")
        return
    TesteImg := UI_AbrirImagem(ArqEscolhido)
    if (!TesteImg) {
        Status("Não consegui abrir essa imagem. Tenta um PNG ou JPG.")
        return
    }
    DllCall("gdiplus\GdipDisposeImage", "UPtr", TesteImg)
    TemaImagem := ArqEscolhido
    UI_TrocarTema("imagem")
    Status("Fundo trocado! Ajusta o Escurecer se o texto ficar difícil de ler.")
return

; ---- gerado por tools/som/gen_som.py (som original "adaptou", sintetizado) - nao editar na mao ----
SomAdaptouB64() {
    s := ""
    s .= "UklGRmScAABXQVZFZm10IBAAAAABAAEAgD4AAAB9AAACABAAZGF0YUCcAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA//8AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAEAAAABAAEAAQABAAEAAQACAAIAAQABAAAAAAAAAAAAAAD/////AAD///////8AAP///v/9//3//f8AAAAAAAAAAAAAAgADAAQAAwAAAAAAAQAAAAAAAAABAAAAAgAEAAIAAQABAAAAAAD+//z/+v/3//j/+//7//z//v/9/wAAAAAEAAQAAQAAAAAA//8AAP///v/+//7/AgABAAEAAgADAAMAAwAAAAIAAQABAAIAAAAAAAEAAAABAAEAAAAEAAMAAQABAAEAAgADAAMAAQAAAP//BAAEAAEAAAD//wAAAgD//wEAAAABAAUABgAIAAQA/f8AAP//AAABAP7/AAD+//z//f/+/wAA+//w//T/8v/w//P/9f/3//f/9/8AAAAA/f8AAAAA/f/4//n/+v/+/wMACAAJABIAFwAVABIAEAAFAAAAAAD///f/9v/5//n/+f/8//z//f/9//7/BQACAAAAAgAGAAkABgABAP7/AAAJAAkACgAHAAcADgAQAAsABgAEAAMAAQAGAAEAAQD///7/8f/s//T/6v/m/+r/6P/k/+3/8f/2/+7/9f/6//T/+f8GAAAADwAKAA4AEQARABEAEgAQABEAEAAJAAkADgAHAAYACwACAAgA+/////H/5v/t/+v/5v/z/+//+v8BAA4AEwAMABUAEAAMAAwAEQACAP////8GAP//9//2//7/DAAMAAAA+v/y//P/9//v/+b/2v/n//3/BQAfAB8AIQAsACoALwAhAB8AIAAPABkAEAD7//f/8//7/+L/0f/e/9//7f8CAA0AFAAVAB8AJAAJAAAA/v/7//D/8f/o//P/8P/r//D/4//U/8v/t//J/8D/w//Y/9v/2v8DAB4ACQACAA4AHgAaACQAPQBCAEsAcgBvAHMAWQB0AG0AWQBGADwAFgANAPL/8v+//6f/pf+a/5H/q/+Y/5//n/+x/6v/oP+3/8H/0//m/+n/BwARADUALQAqAC4AKgAkADgALgApADMASQBEADIAHQAPAAoA/P/+/9j/4f/i//T/2P/N/9n/4v/X//P/5v/z/8r/6/8UAAYAAAD+/wkABAD//xgAJgAuACQAMgBCABgAIAApABwABAD1/wcAAADm/wMAGwArACMAGQD8/+P/4v/v/93/vv+v/5D/zv/z/wAA7v/b/wAAFgDk/xQA/f/8/97///8AAPv/BQA9ADwALwAPACIALwBaAFQAPQAnAPL/8P8HAAAA5f+o/6z/xf/E//X//f/u//j/6/9JAFAAFQD0/wgADAAhAAEABQCx/8n/2P8dAAoA8/8HAAEA/v8OABIANgAUAOL/2v+e/+z/9P8HABgA//8EACoANQBPADEASAAwAC8AIAAYABwA7P/7/wAA2P/U/4D/n//A/+P/+P+v/7j/+f8WAFUAMQD9/+j/+P8hACMA6//a/9D/AADr/+z/6f/7/+z/9/8HAPn/8P88ACgAGgBBAA4APAAwAFQAVwA8ADUATQAaAEcAKwAsAPL/6P/W//H/2v+4/6L/gv+w/7X/uv+w/4//ef+d/9f/w/+u/6P/zv/v/z4AfABAACYAGQAmAEMASABDAOD/AAAtAFgAUwAzABIA6P+f/8z/kf+T/5H/6v8RACsAHQBlAGEANgAOAPr////C/6f/xf80AN3/CgA4ABQA6/8fACwAMgAFAC8AJgD+/xcALgAqAD4AeQAvAAAAFgAlAD4ASwBMADcA7v8eADQAFgA3ACEAxv/S/8D/pv+p/5H/nv9r/zv/dP+V/4T/yv/I/xoA9P8IAH0AdQA7AH4AXwAZANT/FQBBAPj/KAA9ABsA8v8sANL/zP+k/5n/kv9//wQAEwDx/x0ARQA8AGAAdwCZADYAcgBlAHQABgA7AIUATwAoABQA9P+z/wQAcQBBAMj/uf/U/w4A1P/M/7r/iv+1/8n/EQBAALP/3v8uAEUAHACe/6L/TP8B/3//a/9Q//X+O/9+/2j/+/8cABYAzv8RAJ4AaQBuAHYAUAAAAPH/owBpAHYAfgCFAM8AoQDmAMgANAAmAOT/FgAiAPH/w//C/8z/CAAHAPT/8P8HABwABwDp/9r/8f8eALr/iP9v/0L/Qf9x/27/f/8A/zX/d/+Q/3//mf9L/5r/v/9QAMkAnADbABYBfgG5AWwBCQG+ADcAbgBtAHYATQBiAIgAWABFADAAzv+C/0H/1P4P/y7/T/8C/1b/sf9j/5v/z/93/4T/uv/3/2MA3v+iAEoAKQCTABwBWgE1AX4A8gCVALAA3QBVAL3/dv+S/4v/if8s/3H/e/83/9/+k/61/lT/ff+j/5b/O//g//f/WQBSAGoAJQBJAHsA3wDDAJ8AiABtAEkATwCNACgAiwCqAAcBFQHAAM8AtADBAFAAb//5/k3+Ff5x/gb+Ff67/WH+Cf+T/zUAxgAAAdwA4gAIAQ8B9gAWAZMAgABBAOoABwHkAIIAmgC0ANQAKwC+/zj/6/4L/2P/Av9T/mn+sf40/2v/lv/L/43/XP+m/1AAIwC3AH8AtwA1AEUABgHCACgAdgDu/7D/F/+A/67/hP+//x8ATgDT/3wAEgFYASEB2ADVAJMAfADhAFgAOwCT/z//6/4D/zv/+/4R/+v/cP/g/3sAfwBVAGwAdQAHAKv/EgAyAKQAogAVAUgB7gA2AewAjACJAMn/nP96/zz/jv+i/7D/4f/c/vH+LP8H/+f+mv6t/kX+P/7w/ir/Cf8k/07/"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "8fG38rzzTvTf85Lz2PQC9wv4lvcf94D3Nfjq+Mf5Qvqy+fv4ufmd+7D8RPy4+xz8/vze/dv+iP8i/0j+nv4rAAsBOQDv/nz+p/7j/kv/nf8J/+397v1w/6wATgBD//P+TP+o/xEAaADn/6n+Qf5q/54AUQA1/9f+X/8XAOcAxQHtATwBHgGPAkEEaQRdA7wC9QJbA8MDQAQqBDADlwKdA0sFuAXgBFcEvQRlBfoFmQa0BtEF+wSaBQ0HYQdEBkQFTgXUBWEGEgd4B/UGWAYiBwMJAApcCXgIcwjhCDQJigmbCbwIgQd8B8EIeAmbCFsHCgdfB6cH7AcACC4HyAVXBTsGvgaQBakDjwI8AvoBvwGAAY8ABP9Z/j//MwCg/yT+UP1Q/V/9Vv1C/YT8//oK+qH6jPsR+4n5mvi2+Bf5bvnS+bb5zPg7+Cz5qfrN+pD5lPiS+Nz4Cfk9+Q35C/gw99f3Zfnt+Qr5Qfh9+B/5lfn8+Qb6KPke+Ff4kPnl+ab4P/fm9ir3YPeZ96f38/b/9UP2zPfC+BX48/a69iz3iPfR9/r3avdv9n32APhT+SX5Z/ib+LP51fri+9z8L/3p/GP9R/8cAVcBnQCWAHwBfAJZAy4EegQgBF8EJQY8COMIYghbCEUJSwoOC7ILzgscC7EKsAs9DYMNgAzbC1IMIg3EDVkOkQ4FDpQNfA4kEKIQkg+ADm4OwA7TDsUOaQ5JDRIMJgxJDZ0NZgwDC6YK1ArHCocK/wmvCAcHaQbrBswGCgXcArIBTgHWAD4AjP9C/p78+vuy/Cb9/fsg+h358Piz+D34qveH9uT0C/Sr9GP1rfQp83zy3fJe86vz6fO08+nyqfLS8z31NvUL9HHz7vOl9CH1j/Wn9Sr1FvV79n/4S/nK+Jn4e/mj+nP7EvxO/M37Xfsz/Mn9T/5j/Zb87/zH/Vv+xf7x/nX+6P2L/h0AzQDe/7L+kf4E/zb/Lf/y/h7+G/07/Zf+ev/Z/tv97f3J/nv/5/8mANL/Gv87/5YAoQEVAeD/m/9GAOgAQwGFAVYBvgDmAGsC8APqA+0CpAJQA/gDOwRNBOsD/AKQAoUDzQS/BKIDJwPSA7QEPgWiBbEFLgX2BAgGkgfSB7gG8AVLBvkGSwdrB0oHnwYiBvYGlgg0CV8Ingf7B8YIKgk7CQEJJAgrB0kHUQiJCDsHzAWGBe4FEQbrBZwFzQTSA9gD8QRyBVAEtQIaAkICLAK0AQ0B7/+L/gz+1v5t/4j+Bf18/On8Pv0s/e78Qvws+7j6gftE/In76/kd+Wr5yvnI+ab5P/l4+EH4YvnO+tz6x/k++dD5hPq4+qf6QfpX+bf4W/mH+oj6Svlx+NH4ivnW+dz5pvnw+FX43fgQ+jD61/iT93736/fx96n3Ofdi9p31B/Zx9yf4aveS9ur28/el+PP4Efm++EL4uPg++kX7z/oB+lj6lfug/Ef90P0E/gT+0/7HAG8CgwLhASgCXANiBOAEIwUOBaYE6ARqBvgHHghpB4QHtwjrCZYKAAsYC8EK0AoEDGgNaA1HDLsLWQwiDWMNYA0oDZMMUgxEDbAO5Q7IDfgMUA3rDe8Nhw3YDLILpAqtCmcLKQuLCRII2QcoCAIIdwe/BqUFhgRfBAYF3AQpA0kBkgCIABcAL/8g/sX8X/vy+pf7yvuI+uj4afjK+OL4cvjP99z2s/VH9fX1a/Zx9eTzZfP783/0hvRt9Cz0vfP38131xfbB9tv1wfXD9r/3Hfgy+BD4p/e29/f4gvrN+g367/kI+0v88Pw5/Ur9+/zi/NH9Iv9A/xP+QP2p/Wj+lP5d/gf+bv0K/bz9HP+K/5j+xP0q/hL/bP9C/+j+Pf6W/eX9DP+F/5r+nf3k/e7+lP+5/73/hf87/7//KAEHAmEBUABWADcBwAGqAWQB7gBgAJIA2QHuApgCpwG3Ac4CtQPwA+MDngMaAxoDIwQnBc0EnQNGAx0E+AQzBSwFDAW+BOAEEwZ5B5MHlQYpBuwGywfxB6gHNweHBiAGyAboB/YH1gYeBrIGogfwB8QHcwfeBmEGywbBB8AHXgYZBRUFmAWHBe4EPARjA6ICywK8A/sDzgJ/AWQB+wEMAnMBpQCh/47+Pf7R/vT+tv0m/Mf7X/ys/Fz85/ta+736xPq9+3T8v/tp+hL6xfpB+wb7ivr8+Vn5SvlH+k77Cvv2+br5qvqP+6/7bPsE+2T6F/q5+ob7F/uf+cf4M/nM+bL5Nvm0+Bf4x/dw+H/5fPlH+HP35veu+MD4Svi+9xT3nvYb9z74kviu9wH3sff++Lr55fn8+fX5/fnM+kr8Ff2B/NH7Xfyq/XX+m/6m/qr+v/6V/0QBhAJlAusBkwIhBEMFmgWuBaUFhgX2BUYHWwgYCEIHdAe+CNYJLAo/CkoKPwqkCuULEg3nDN0LmAt0DDUNHA2ZDA0MbQsuC90Lvwx5DDYLkwoyC/UL5QtPC6MK0QkuCVsJ2glMCZIHPAYzBogGJQY4BUoEVgORAp4CMAPkAlAB3v+v/wQApv+U/mX9LPwO+7X6EPvU+lf50/eh90L4Z/jd9zr3nfYL9h327vZR92L2IvUO9fD1dPY59tj1kvVj9dD1Hfc7+BX4Y/e39yD5RvqJ+nL6Vvos+mb6cPtx/Df8NvsP+x/8KP1e/TL9Ev3u/Bn9Df4h/wr/8v1w/Sn+/v70/mP+2P1U/Rj9sf2t/rn+tP0h/eb9DP9r/yn/3f6O/l7+4v7a/wAA7/4I/nL+dP/N/3z/Kf/w/t7+ev+yAEwBoADd/1IAhAEXAtQBZwEIAbwABQEFAqAC/gEUAVwBoQKDA5ADZwNTA0YDqgO/BJAFGQUMBPsD+gS2BY0FFwXDBIYEtgSvBaUGcgaBBWYFfgaAB5AHIwfABl8GQQbcBpgHQQf+BWEFEQbwBvYGdwYPBroFnQUsBv4G1QaQBaYE/gSlBWoFfwSUA8MCIgIuArACdAIYAfD/HADiAPEAOwB3/8v+OP41/rj+"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    s .= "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"
    return s
}

; ============================================================
;  RODA GRANDE DA ADAPTACAO (PASSO 23)
; ============================================================
; Quando o Automatico se adapta, a roda dourada de 8 raios aparece grandona no meio da tela:
; surge crescendo, da o "tranco" de 1/8 de volta (com uma onda de luz), balanca e some.
; Fica numa janela transparente que o clique atravessa, na faixa de cima do meio da tela
; (acaba antes da linha 586 em 1080p: nao cobre nada que o macro fotografa).
; Anima sozinha por um timer de 20ms (~50 quadros/s, 1,35s no total), sem atrapalhar o minigame.

RodaCriar() {
    global
    local r
    if (RodaHwnd)
        return
    G_Iniciar()
    RodaImgs := {roda: G_BitmapDeBase64(RodaImgB64("roda")), brilho: G_BitmapDeBase64(RodaImgB64("brilho"))}
    Gui, Roda:New, +AlwaysOnTop -Caption +ToolWindow +E0x8080020 -DPIScale +HwndRodaHwnd
    RodaTam := 400
    r := G_DIB(RodaTam, RodaTam, 32)
    RodaHbm := r.hbm, RodaBmp := r.bmp
    RodaDC := DllCall("CreateCompatibleDC", "Ptr", 0, "Ptr")
    DllCall("SelectObject", "Ptr", RodaDC, "Ptr", RodaHbm, "Ptr")
    RodaG := G_Graficos(RodaBmp)
    DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", RodaG, "Int", 6)    ; bilinear "de qualidade"
    RodaVisivel := false, RodaT0 := 0
}

; Comeca a animacao (no meio da tela do Roblox; sem Roblox, no meio do monitor).
RodaIniciar() {
    global
    local cx, cy, cw, ch, esc
    RodaCriar()
    if (RobloxID && WinExist("ahk_id " RobloxID))
        ClientRect(RobloxID, cx, cy, cw, ch)
    else
        cx := 0, cy := 0, cw := A_ScreenWidth, ch := A_ScreenHeight
    esc := ch / 1080
    RodaLado := Round(RodaTam * esc)
    RodaX := Round(cx + cw / 2 - RodaLado / 2)
    RodaY := Round(cy + (360 - RodaTam / 2) * esc)          ; centro na linha 360 -> vai de 160 a 560
    RodaEsc := RodaLado / RodaTam
    RodaT0 := A_TickCount
    SetTimer, RodaTick, 20
    RodaQuadro()
}

RodaTick:
    RodaQuadro()
return

RodaQuadro() {
    global
    local t, g, a, esc, ang, gs, x, al, onda, rr, c, pt, sz, org
    t := A_TickCount - RodaT0
    if (t > 1350) {
        SetTimer, RodaTick, Off
        if (RodaVisivel) {
            RodaVisivel := false
            Gui, Roda:Hide
        }
        return
    }
    g := RodaG
    DllCall("gdiplus\GdipGraphicsClear", "UPtr", g, "UInt", 0)
    ; tamanho: surge crescendo (0,55 -> 1,06 -> 1) e no fim cresce um tiquinho sumindo
    esc := (t < 140) ? 0.55 + 0.51 * (1 - (1 - t / 140) ** 3) : (t < 210) ? 1.06 - 0.06 * (t - 140) / 70
        : (t > 1000) ? 1 + 0.08 * (t - 1000) / 350 : 1
    ; giro: o "tranco" de 45 graus (passa um pouquinho e volta) + balancinho que morre
    if (t < 170)
        ang := 0
    else if (t < 400)
        ang := 49 * (1 - (1 - (t - 170) / 230) ** 3)
    else if (t < 520)
        ang := 49 - 4 * (t - 400) / 120
    else
        ang := 45 + 1.5 * Sin((t - 520) * 0.025) * Exp(-(t - 520) / 260)
    ; brilho atras (estoura no tranco)
    gs := (t < 170) ? 0.7 + 0.3 * t / 170 : (t < 330) ? 1.0 + 0.35 * Sin((t - 170) / 160 * 3.14159) : 1.0
    x := 200 - 190 * gs * esc
    DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", g, "Int", 3)       ; brilho: bilinear simples (rapido)
    DllCall("gdiplus\GdipDrawImageRect", "UPtr", g, "UPtr", RodaImgs.brilho, "Float", x, "Float", x, "Float", 380 * gs * esc, "Float", 380 * gs * esc)
    DllCall("gdiplus\GdipSetInterpolationMode", "UPtr", g, "Int", 6)       ; roda: bilinear caprichado
    ; onda de luz saindo no tranco
    if (t >= 170 && t < 620) {
        onda := (t - 170) / 450, rr := (118 + 80 * onda) * esc
        al := Round(210 * (1 - onda))
        c := G_Caneta((al << 24) | 0xFFE27A, 6 * (1 - onda) + 1)
        DllCall("gdiplus\GdipDrawEllipse", "UPtr", g, "UPtr", c, "Float", 200 - rr, "Float", 200 - rr, "Float", 2 * rr, "Float", 2 * rr)
        G_Apagar(0, c)
    }
    ; a roda (girada em volta do meio)
    DllCall("gdiplus\GdipTranslateWorldTransform", "UPtr", g, "Float", 200, "Float", 200, "Int", 0)
    DllCall("gdiplus\GdipRotateWorldTransform", "UPtr", g, "Float", ang, "Int", 0)
    DllCall("gdiplus\GdipDrawImageRect", "UPtr", g, "UPtr", RodaImgs.roda, "Float", -150 * esc, "Float", -150 * esc, "Float", 300 * esc, "Float", 300 * esc)
    DllCall("gdiplus\GdipResetWorldTransform", "UPtr", g)
    DllCall("gdiplus\GdipFlush", "UPtr", g, "Int", 1)
    ; transparencia geral: aparece rapido e some devagar
    a := (t < 120) ? Round(255 * t / 120) : (t > 1000) ? Round(255 * (1350 - t) / 350) : 255
    a := (a < 0) ? 0 : (a > 255) ? 255 : a
    VarSetCapacity(pt, 8, 0), NumPut(RodaX, pt, 0, "Int"), NumPut(RodaY, pt, 4, "Int")
    VarSetCapacity(sz, 8, 0), NumPut(RodaLado, sz, 0, "Int"), NumPut(RodaLado, sz, 4, "Int")
    VarSetCapacity(org, 8, 0)
    if (RodaLado = RodaTam)
        DllCall("UpdateLayeredWindow", "Ptr", RodaHwnd, "Ptr", 0, "Ptr", &pt, "Ptr", &sz, "Ptr", RodaDC, "Ptr", &org
            , "UInt", 0, "UInt*", (1 << 24) | (a << 16), "UInt", 2)
    else
        RodaJogarEscalado(a)
    if (!RodaVisivel) {
        RodaVisivel := true
        Gui, Roda:Show, % "NA x" RodaX " y" RodaY " w" RodaLado " h" RodaLado
    }
}

; Tela que nao e 1080p: amplia/reduz o quadro pro tamanho certo antes de mostrar.
RodaJogarEscalado(a) {
    global
    local r, pt, sz, org
    if (RodaLadoFeito != RodaLado) {
        if (RodaHbm2) {
            DllCall("gdiplus\GdipDeleteGraphics", "UPtr", RodaG2)
            DllCall("gdiplus\GdipDisposeImage", "UPtr", RodaBmp2)
            DllCall("SelectObject", "Ptr", RodaDC2, "Ptr", RodaOb2, "Ptr")
            DllCall("DeleteObject", "Ptr", RodaHbm2)
        } else
            RodaDC2 := DllCall("CreateCompatibleDC", "Ptr", 0, "Ptr")
        r := G_DIB(RodaLado, RodaLado, 32)
        RodaHbm2 := r.hbm, RodaBmp2 := r.bmp
        RodaOb2 := DllCall("SelectObject", "Ptr", RodaDC2, "Ptr", RodaHbm2, "Ptr")
        RodaG2 := G_Graficos(RodaBmp2)
        RodaLadoFeito := RodaLado
    }
    DllCall("gdiplus\GdipGraphicsClear", "UPtr", RodaG2, "UInt", 0)
    DllCall("gdiplus\GdipDrawImageRectI", "UPtr", RodaG2, "UPtr", RodaBmp, "Int", 0, "Int", 0, "Int", RodaLado, "Int", RodaLado)
    DllCall("gdiplus\GdipFlush", "UPtr", RodaG2, "Int", 1)
    VarSetCapacity(pt, 8, 0), NumPut(RodaX, pt, 0, "Int"), NumPut(RodaY, pt, 4, "Int")
    VarSetCapacity(sz, 8, 0), NumPut(RodaLado, sz, 0, "Int"), NumPut(RodaLado, sz, 4, "Int")
    VarSetCapacity(org, 8, 0)
    DllCall("UpdateLayeredWindow", "Ptr", RodaHwnd, "Ptr", 0, "Ptr", &pt, "Ptr", &sz, "Ptr", RodaDC2, "Ptr", &org
        , "UInt", 0, "UInt*", (1 << 24) | (a << 16), "UInt", 2)
}

; Clicou na roda do painel (aba Vara, Automatico): mostra a animacao e toca o som, pra ver como fica.
PainelTestarAdapta:
    RodaIniciar()
    if (SomAdaptar)
        TocarSomAdaptou()
return

; ---- gerado por tools/roda/gen_roda.py (roda dourada grande da adaptacao) - nao editar na mao ----
RodaImgB64(nome) {
    s := ""
    if (nome = "roda") {
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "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"
        s .= "1YT3U+xwAjrksl2t0GO1XiMkXMAmFHSwlRpPZw5rWufhIV6aE2N8zBW+bH5q1O7dOG3nleG+a6faEBJSJaMm3e1FCohg/lLHgzFu4bfGAURrPd/BS3OVKgzUKmMWFBgRFf2pJi555lBKx4r/BZtBQKv3Z70FWiv8jslgK+O1q+gO61V748rCvqSqMSEqNCKqsVgCR3VdfEjeXXhzuBQUbA37vlG1v3i5WJbWMEZ7BZtcs7eGMVprbrOCFyqAVolWccmIqCVxkreln1BxlygY37lDezkovRyyDFYoOopUYjVZ3uB+EhhsRV+bsypu6Ej6TM88KgVGROHAkhULsDCvsXlcylZI1iWfbA9D+8IcnzXAOQUOgkAr0Yg1QKrvRLw2qB02ceViAjW9vocNkLEFcsWPK7GQgtRxN3AYyBuU+n1ecHdsSoulXKwszzBlA5y0qiSm9If1I9ZvLV/bg2+4+35j3aC4cbW9Knm822wSOcql1MKEFISgMqsQWHC6EzqJzZ5JUpdJxD/ZW/OtleZoI32hGlgvzsrGvnyAJauaqAHZsXMVqbJiU0i6UTM1TVgRc3DkzJLM5SiprCzr8wKaw6fY8SbEWaw+NzasKBV+4/sd0s43WZSUv+okoPigTe4jYDHBTe8wqMSPLZaSby1eW7/15lSlI13Sw1Cjfo/kX1BD/saXjNiFQkYti8wA5Yr7XhP+g0Zqlwi+NS8TblLe/TJyoNb4KN0XpKa1XE5k0+AoWOPm5P03DXdhzTvHC4aAbVoIryWdVE37DV+QkP3hGh/lhryakH4IjnSJw3EwQl40N3/Hgn+wjs3ds9XJTqIozGfz4fTKcmVtItmGXIK7epU4zGyjD8YI9J3N5svm4WVmHXdgyOhOT6dwLMOOGFyZ/jO4tx+yl242J5lIIf6GnPGI+NBozUJosn2LGIn6TbfZ9Ld6ueVrh6NGY7TOjhoghC4bZdOqcxtrJ7X9t/4+z8gUQutqZlBS/K/8S663TyyKe/fpsRGldbaDpdva3IIQuqXPQQ0p07YbyPxzPlL8BRqdVqSkuLMBtfq/smFVqBA6WoC5My0cnQBixhdaVBjSfZ7t/HASVsku0vZO/uCo8LBbadWPqaSYaHt3fqilLvI6QuHFgRJCm9L+jY1t/NdLssALlaR4QYjfBS2iGkdJcYRKVih0un/4LCtrwAJJ8QuqGteXRg7/4LAOtcReS4pDF/Tg6Pj9DhbACkiKTZXsDhZ1Q66/fiBC6BYVQu/c0AzwWHFoRQuhdwE+pL+OEEJHqsb/4EkpqlVDQugo1fhuu4MiWY2KCqF32x26kaaSYkPcS/Sqk109C0o0VRCrBhTFwrB2JZpA8S8k7Q0JoXdeqMvKIO01UFEh9K6sTA4stKRYaW4NIfTOsOhRWFX15YoWQu+OwoxDVtR8qg4NRAi9O2QNHt+bkmKpWF3v8f2/QWaqhSGoKQad7AZ7zf3L02IKbIcoiitrlBz9O3mi6urJuhl5nrjxq+/HXex80IzyY3INiomKs+Qq0593sT0kKY6U9gqZ7M6uInpcR9wiCN3l3T34BFuCn/X+qV7vfwFUw47BU4lgmAAAAABJRU5ErkJggg=="
    }
    if (nome = "brilho") {
        s .= "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAMAAAD04JH5AAADAFBMVEX/zUb/zUb/zUb/zUb/zUb/zUb/zUb/zUYAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAACD66gQAAABAHRSTlMFLU1ujq3M5QAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAALy70JwAAAXBJREFUeNrtmguOwyAMREtC6f1vvKuqqSCxadPaHmt33gXmyeQDNpcLIYQQQgghhJBPKQPQ8GiJMgEcH6BQ3gAc76hQToDO9zAoBWugxCy/hBjI0T2+Bq/SZQe3/EXFyeDd+KNCfL6Hwan4gwIg39pAz187dAOv/PWAk4Gcv4rIBnH5LgaSwDrBWuBsvrnBPL8+mRuYFkBI3zlYlmBSgFo1A8sS6AWo9bXB9wLn8h0MVIEt8fpgZ+AnMOZfO0QDO4GxAEL+zuBQAtsVkPI3A9M1mK7AltvaYGC6BopAX4B2Ry2Bo0CfPxiECrQ2GPgJLJ8KLL4C9+jb7Wnw/wTilgD+EGZ8DZEfIuCnOPpnBP8dJ9qQpNmSRW9K4dvyTAcT0NEMfjjFH8/hDQp8iwbepMK36eCNSnyrFt6sxrfr8QML/MgGP7TCj+3wg0v86BY/vMaP7/EXGBJc4UhwiSXBNZ4EF5kyXOUihBBCCCGEkL/ED410JhVgfxC6AAAAAElFTkSuQmCC"
    }
    return s
}

; FISCHMACRO-FIM (nao apague esta linha: o atualizador confere que o arquivo veio inteiro)
