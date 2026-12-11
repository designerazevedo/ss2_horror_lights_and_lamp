SS2 HORROR LIGHTS & SHADOWS  -  System Shock 2: 25th Anniversary Remaster
==========================================================================

[ENGLISH]

What it does
------------
- Faulty lamps: they flicker, stutter, go out for a few seconds and come
  back. Some are nearly dead.
- Hanging lamps swing, and the shadows swing with them.
- During an alarm, the lights near you pulse red.
- Every few minutes, a power surge makes the faulty lamps fail together.
- Real-time shadows: monsters, people and objects (crates, machines, weapons
  on the floor) cast shadows from the 8 strongest lights near you.
- Darkness: away from the lamps the station goes dark. Screens, signs and
  lamps stay lit.
- Head lamp (T key): a forward-only beam from just above your eyes. It casts
  shadows and sometimes falters, like a weak battery.
- Settings window (L key): adjust light and shadow with the mouse, live.

Pairs with "SS2 Player Body" (your own body in first person): with both,
your body's shadow moves with the lamps and the head lamp.

Install
-------
1. Close the game.
2. Extract the zip anywhere.
3. Double-click INSTALL.bat and accept the administrator prompt. It finds
   the game on Steam, GOG or Epic. If it can't, it asks for the folder.
4. Start a NEW game. A save only runs the mods it was started with.

The installer also:
- switches the game to Direct3D 11 (required for the shadows);
- binds the head lamp to T (or the first free key of H, Y, N, G, J);
- keeps an existing d3d11.dll from another mod (e.g. ReShade) as
  d3d11.dll.bak.

Uninstall
---------
Double-click UNINSTALL.bat.

Keys
----
- T: head lamp on/off. To change it, edit this line in user.bnd (in Saved
  Games\Nightdive Studios\System Shock 2 Remastered):
    bind t "set dummy_cmd headlamp"
- L: opens/closes the settings window. While it is open, the mouse only
  moves inside it; the camera stays still. Ctrl+L and Alt+L still quick-load.
  Message history, which used L, needs another key. To change the window
  key: PanelKey in SS2Shadows.ini (virtual-key code; 76 = L).

Settings window (L)
-------------------
- Shadows and darkness: the whole effect on/off.
- Shadow lights (1 to 8), range, strength, edge softness, shadow length.
- Whether objects cast shadows.
- Darkness, light around lamps, glow that stays lit.
- Head lamp shadow and cone.
- Shadow resolution (takes effect on the next start).
- "Defaults" restores the defaults. "Close and save" saves to
  SS2Shadows.ini.

Requirements (8 shadow lights)
------------------------------
- Minimum: GTX 1660 Super, RTX 2060 or RX 5600 XT, 4 GB video memory, for
  1080p at 60 fps.
- Recommended: RTX 3060, RX 6600 XT or better, 6 GB, for 1440p at 60 fps.
- Weaker cards (GTX 1060, GTX 1650, RX 580): in the window (L), set "Shadow
  lights" to 4. If still slow, set "Shadow resolution" to 512.

Known issues
------------
- Made for Nightdive's 25th Anniversary Remaster. Not for the original 1999
  SS2.
- Direct3D 11 only. The installer sets it.
- Another mod using d3d11.dll (e.g. ReShade) or dxgi.dll (e.g.
  SS2GraphicsHook) may conflict.
- Installing mid-campaign does not change old saves: start a new game.

Advanced settings
-----------------
- cam_user.cfg (in Saved Games\Nightdive Studios\System Shock 2 Remastered):
  - hl_flicker_chance 35: % of faulty lamps;
  - hl_swing_chance 60: % of hanging lamps that swing;
  - hl_alarm_red 1: red light during alarms;
  - hl_surges 1: power surges;
  - hl_lamp_bright 85: head lamp strength;
  - hl_lamp_radius 40: head lamp reach;
  - hl_lamp_flicker 0: head lamp never falters.
- SS2Shadows.ini (game folder): everything the window adjusts, with
  comments.


[PORTUGUES]

O que faz
---------
- Lampadas com defeito: piscam, gaguejam, apagam por alguns segundos e
  voltam. Algumas estao quase mortas.
- Lampadas penduradas balancam, e as sombras balancam junto.
- Durante um alarme, as luzes perto de voce pulsam em vermelho.
- De tempos em tempos, uma queda de energia faz as lampadas defeituosas
  falharem juntas.
- Sombras em tempo real: monstros, pessoas e objetos (caixas, maquinas,
  armas no chao) projetam sombras das 8 luzes mais fortes perto de voce.
- Escuridao: longe das lampadas a estacao fica escura. Telas, letreiros e
  lampadas continuam acesos.
- Lanterna de cabeca (tecla T): um feixe so para a frente, saindo de cima
  dos olhos, que projeta sombras e falha de vez em quando, como uma bateria
  fraca.
- Janela de ajustes (tecla L): ajusta luz e sombra com o mouse, na hora.

Combina com o mod "SS2 Player Body" (o seu corpo em primeira pessoa): com os
dois, a sombra do seu proprio corpo se move com as lampadas e com a lanterna.

Instalar
--------
1. Feche o jogo.
2. Extraia o zip em qualquer pasta.
3. De dois cliques em INSTALL.bat e aceite o pedido de administrador. O
   instalador acha o jogo na Steam, GOG ou Epic. Se nao achar, ele pergunta
   a pasta.
4. Comece um JOGO NOVO. Um save so roda os mods com que ele foi iniciado.

O instalador tambem:
- poe o jogo em Direct3D 11 (obrigatorio para as sombras);
- liga a lanterna na tecla T (ou na primeira livre entre H, Y, N, G e J);
- guarda como d3d11.dll.bak um d3d11.dll que ja exista e seja de outro mod
  (ex.: ReShade).

Desinstalar
-----------
De dois cliques em UNINSTALL.bat.

Teclas
------
- T: liga e desliga a lanterna. Para trocar, edite no user.bnd (em Saved
  Games\Nightdive Studios\System Shock 2 Remastered) a linha
    bind t "set dummy_cmd headlamp"
- L: abre e fecha a janela de ajustes. Enquanto ela esta aberta, o mouse so
  mexe nela; a camera fica parada. Ctrl+L e Alt+L continuam carregando o
  jogo. O historico de mensagens, que usava o L, precisa de outra tecla.
  Para trocar a tecla da janela: PanelKey no SS2Shadows.ini (codigo
  virtual-key; 76 = L).

Janela de ajustes (L) - em ingles
--------------------------------
- Shadows and darkness: liga e desliga o efeito todo.
- Shadow lights (1 a 8), Light range, Shadow strength, Edge softness e
  Shadow length: as luzes e a forma da sombra.
- Objects cast shadows: se os objetos fazem sombra.
- Darkness away from lamps, Light around lamps, Lamp reach e Glow kept lit:
  a escuridao e a luz das lampadas.
- Head lamp shadow e Head lamp cone: a sombra da lanterna.
- Shadow resolution (essa so vale ao reiniciar o jogo).
- "Defaults" volta tudo ao original. "Close and save" grava no
  SS2Shadows.ini.

Requisitos (8 luzes com sombra)
-------------------------------
- Minimo: GTX 1660 Super, RTX 2060 ou RX 5600 XT, com 4 GB de video, para
  1080p a 60 FPS.
- Recomendado: RTX 3060, RX 6600 XT ou melhor, com 6 GB de video, para 1440p
  a 60 FPS.
- Placa mais fraca (GTX 1060, GTX 1650, RX 580): na janela (L), baixe "Shadow
  lights" para 4. Se ainda pesar, ponha "Shadow resolution" em 512.

Problemas conhecidos
--------------------
- Feito para o 25th Anniversary Remaster da Nightdive. Nao funciona no SS2
  original de 1999.
- So funciona em Direct3D 11. O instalador ja ajusta.
- Outro mod que use d3d11.dll (ex.: ReShade) ou dxgi.dll (ex.:
  SS2GraphicsHook) pode conflitar.
- Instalar no meio de uma campanha nao muda os saves antigos: comece um jogo
  novo.

Ajustes avancados
-----------------
- cam_user.cfg (em Saved Games\Nightdive Studios\System Shock 2 Remastered):
  - hl_flicker_chance 35: % das lampadas com defeito;
  - hl_swing_chance 60: % das lampadas penduradas que balancam;
  - hl_alarm_red 1: luz vermelha nos alarmes;
  - hl_surges 1: quedas de energia;
  - hl_lamp_bright 85: forca da lanterna;
  - hl_lamp_radius 40: alcance da lanterna;
  - hl_lamp_flicker 0: lanterna sem falhas.
- SS2Shadows.ini (pasta do jogo): tudo o que a janela ajusta, com
  explicacoes.

System Shock 2 (c) Nightdive Studios.
