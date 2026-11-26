typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module child #(parameter cfg_t K = '{a: 4, b: 3}) (output logic [31:0] n, output logic [31:0] m);
  typedef logic [K.a-1:0] a_t;
  localparam int unsigned NB = $bits(a_t);
  always_comb m = $bits(a_t);
  assign n = NB;
endmodule
module dut (output logic [31:0] n, output logic [31:0] m);
  child #(.K('{a: 1, b: 2})) v (.n(n), .m(m));
endmodule
