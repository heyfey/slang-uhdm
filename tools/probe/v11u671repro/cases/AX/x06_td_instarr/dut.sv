parameter k = 3;
typedef logic [k:0] pk_t;
module ch(input logic [3:0] a, output logic [3:0] o);
  wire pk_t w;
  pk_t v;
  assign v = a;
  assign o = v;
endmodule
module top(input logic [3:0] a, output logic [3:0] o [2]);
  ch u [2] (.a(a), .o(o));
endmodule
