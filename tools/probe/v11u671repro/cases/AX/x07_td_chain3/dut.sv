parameter k = 3;
typedef logic [k:0] pk_t;
module ch(input logic [3:0] a, output logic [3:0] o);
  wire pk_t w;
  pk_t v;
  assign v = a;
  assign o = v;
endmodule
module m2(input logic [3:0] a, output logic [3:0] o);
  ch c(.a(a), .o(o));
endmodule
module m3(input logic [3:0] a, output logic [3:0] o);
  m2 c(.a(a), .o(o));
endmodule
module top(input logic [3:0] a, output logic [3:0] o);
  m3 c(.a(a), .o(o));
endmodule
