print: pusha

start:
  mov al, [bx] ; move a single char bx pointed to to al
  cmp al, 0 ; al = 0 -> empty char
  je done ; je -> jump if equal

  mov ah, 0x0e ; tty mode
  int 0x10 ; output current char

  add bx, 1 ; pointer++
  jmp start

done:
  popa ; respawn
  ret ; return

print_nl: ; print \n
  pusha

  mov ah, 0x0e
  mov al, 0x0a ; 0x0a -> move down 1 line
  int 0x10
  mov al, 0x0d ; 0x0d -> goto line start
  int 0x10

  popa
  ret
