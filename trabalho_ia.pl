% ============================================================
% Trabalho de Inteligência Artificial - Puzzle Lógico
% Disciplina: Inteligência Artificial - 2026/1
% ============================================================

% --- Predicados auxiliares ---

ao_lado(X, Y, Lista) :- nextto(X, Y, Lista).
ao_lado(X, Y, Lista) :- nextto(Y, X, Lista).

exatamente_esquerda(X, Y, Lista) :- nextto(X, Y, Lista).

algum_lugar_esquerda(X, Y, Lista) :-
    nth1(PX, Lista, X), nth1(PY, Lista, Y), PX < PY.

na_posicao(Pos, X, Lista) :- nth1(Pos, Lista, X).

em_uma_das_pontas(X, Lista) :-
    ( nth1(1, Lista, X) ; nth1(5, Lista, X) ).

% --- Solucao ---

solucao(Lista) :-
    Lista = [ menino(_,_,_,_,_,_),
              menino(_,_,_,_,_,_),
              menino(_,_,_,_,_,_),
              menino(_,_,_,_,_,_),
              menino(_,_,_,_,_,_) ],

    % == Restricoes de posicao fixa (mais restritivas, aplicadas primeiro) ==

    % Na primeira posicao esta quem gosta de suco de Limao.
    na_posicao(1, menino(_, _, _, _, _, limao), Lista),

    % Na terceira posicao esta quem gosta de suco de Morango.
    na_posicao(3, menino(_, _, _, _, _, morango), Lista),

    % Na terceira posicao esta o menino que gosta do Jogo da Forca.
    na_posicao(3, menino(_, _, _, jogo_da_forca, _, _), Lista),

    % Lenin esta na quinta posicao.
    na_posicao(5, menino(_, lenin, _, _, _, _), Lista),

    % Otavio esta em uma das pontas.
    em_uma_das_pontas(menino(_, otavio, _, _, _, _), Lista),

    % Em uma das pontas esta o menino que adora jogar Cubo Vermelho.
    em_uma_das_pontas(menino(_, _, _, cubo_vermelho, _, _), Lista),

    % == Restricoes diretas (um atributo implica outro) ==

    % Joao gosta de historia.
    member(menino(_, joao, _, _, historia, _), Lista),

    % Quem gosta de suco de Uva gosta de Problemas de Logica.
    member(menino(_, _, _, prob_de_logica, _, uva), Lista),

    % O garoto que gosta de Biologia gosta de suco de Morango.
    member(menino(_, _, _, _, biologia, morango), Lista),

    % O menino que gosta de Matematica nasceu em dezembro.
    member(menino(_, _, dezembro, _, matematica, _), Lista),

    % Quem gosta de Matematica gosta tambem de suco de Maracuja.
    member(menino(_, _, _, _, matematica, maracuja), Lista),

    % O dono da mochila Azul nasceu em janeiro.
    member(menino(azul, _, janeiro, _, _, _), Lista),

    % == Restricoes de adjacencia e posicao relativa ==

    % O garoto da mochila Branca esta exatamente a esquerda de Will.
    exatamente_esquerda(menino(branca, _, _, _, _, _), menino(_, will, _, _, _, _), Lista),

    % Quem gosta de suco de Uva esta exatamente a esquerda de quem gosta de Portugues.
    exatamente_esquerda(menino(_, _, _, _, _, uva), menino(_, _, _, _, portugues, _), Lista),

    % O garoto da mochila Azul esta em algum lugar a esquerda de quem nasceu em maio.
    algum_lugar_esquerda(menino(azul, _, _, _, _, _), menino(_, _, maio, _, _, _), Lista),

    % O menino que gosta de suco de Uva esta em algum lugar a direita do garoto da mochila Azul.
    algum_lugar_esquerda(menino(azul, _, _, _, _, _), menino(_, _, _, _, _, uva), Lista),

    % Will esta ao lado do menino que gosta de Problemas de Logica.
    ao_lado(menino(_, will, _, _, _, _), menino(_, _, _, prob_de_logica, _, _), Lista),

    % O menino que nasceu em setembro esta ao lado de quem gosta de suco de Laranja.
    ao_lado(menino(_, _, setembro, _, _, _), menino(_, _, _, _, _, laranja), Lista),

    % O garoto que gosta do Jogo da Forca esta ao lado do que gosta do 3 ou Mais.
    ao_lado(menino(_, _, _, jogo_da_forca, _, _), menino(_, _, _, tres_ou_mais, _, _), Lista),

    % O menino que nasceu em janeiro esta ao lado de quem nasceu em setembro.
    ao_lado(menino(_, _, janeiro, _, _, _), menino(_, _, setembro, _, _, _), Lista),

    % Quem curte Problemas de Logica esta ao lado do menino da mochila Amarela.
    ao_lado(menino(_, _, _, prob_de_logica, _, _), menino(amarela, _, _, _, _, _), Lista),

    % O garoto que nasceu em setembro esta ao lado de quem gosta de jogar Cubo Vermelho.
    ao_lado(menino(_, _, setembro, _, _, _), menino(_, _, _, cubo_vermelho, _, _), Lista),

    % Quem gosta do Jogo da Forca esta ao lado do dono da mochila Vermelha.
    ao_lado(menino(_, _, _, jogo_da_forca, _, _), menino(vermelha, _, _, _, _, _), Lista),

    % == Garante que todos os valores sao distintos ==

    member(menino(amarela,  _, _, _, _, _), Lista),
    member(menino(azul,     _, _, _, _, _), Lista),
    member(menino(branca,   _, _, _, _, _), Lista),
    member(menino(verde,    _, _, _, _, _), Lista),
    member(menino(vermelha, _, _, _, _, _), Lista),

    member(menino(_, denis,  _, _, _, _), Lista),
    member(menino(_, joao,   _, _, _, _), Lista),
    member(menino(_, otavio, _, _, _, _), Lista),
    member(menino(_, will,   _, _, _, _), Lista),

    member(menino(_, _, agosto,   _, _, _), Lista),
    member(menino(_, _, dezembro, _, _, _), Lista),
    member(menino(_, _, maio,     _, _, _), Lista),
    member(menino(_, _, setembro, _, _, _), Lista),

    member(menino(_, _, _, tres_ou_mais,   _, _), Lista),
    member(menino(_, _, _, caca_palavras,  _, _), Lista),
    member(menino(_, _, _, prob_de_logica, _, _), Lista),

    member(menino(_, _, _, _, geografia, _), Lista),
    member(menino(_, _, _, _, portugues, _), Lista),

    member(menino(_, _, _, _, _, laranja),  Lista),
    member(menino(_, _, _, _, _, maracuja), Lista),
    member(menino(_, _, _, _, _, uva),      Lista).

% --- Predicado principal ---

main :-
    solucao(Lista),
    nl,
    write('=== SOLUCAO ENCONTRADA ==='), nl, nl,
    imprimir_lista(Lista, 1),
    nl, !.

imprimir_lista([], _).
imprimir_lista([menino(Mochila, Nome, Mes, Jogo, Materia, Suco) | Resto], Pos) :-
    format("Posicao ~w:~n", [Pos]),
    format("  Mochila : ~w~n", [Mochila]),
    format("  Nome    : ~w~n", [Nome]),
    format("  Mes     : ~w~n", [Mes]),
    format("  Jogo    : ~w~n", [Jogo]),
    format("  Materia : ~w~n", [Materia]),
    format("  Suco    : ~w~n", [Suco]),
    nl,
    Pos1 is Pos + 1,
    imprimir_lista(Resto, Pos1).
