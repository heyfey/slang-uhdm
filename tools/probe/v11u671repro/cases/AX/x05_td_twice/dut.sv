parameter k = 3;
typedef logic [k:0] pk_t;
module ch(input logic [3:0] a, output logic [3:0] o);
  wire pk_t w;
  pk_t v;
  assign v = a;
  assign o = v;
endmodule
module top(input logic [3:0] a, output logic [3:0] o0, output logic [3:0] o1);
  ch c0(.a(a), .o(o0));
  ch c1(.a(a), .o(o1));
endmodule
