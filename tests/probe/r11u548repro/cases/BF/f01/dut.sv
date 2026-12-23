package q;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 4, b: 3};
endpackage
module dut #(parameter q::cfg_t K = q::C) (output logic [31:0] n);
  typedef logic [K.a-1:0] a_t;
  localparam int unsigned NB = $bits(a_t);
  assign n = NB;
endmodule
