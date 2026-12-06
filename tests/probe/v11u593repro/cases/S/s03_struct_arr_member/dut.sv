typedef struct packed { logic [1:0] a; logic [1:0] b; } st_t;
program prg (input logic [3:0] i, output logic [3:0] o);
  st_t s [2];
  assign s[0] = i;
  assign s[1].a = i[1:0];
  assign s[1].b = s[0].a;
  assign o = s[1];
endprogram
module top (input logic [3:0] x, output logic [3:0] y, z);
  prg u1 (.i(x), .o(y));
  prg u2 (.i(x), .o(z));
endmodule
