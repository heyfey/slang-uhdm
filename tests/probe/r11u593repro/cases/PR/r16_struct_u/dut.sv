program prg (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] h; logic [1:0] l; } s_t;
  s_t s;
  assign s.h = i[3:2];
  assign s.l = i[1:0];
  assign o = s;
endprogram
