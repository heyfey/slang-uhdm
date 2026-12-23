package q;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 4, b: 3};
endpackage
module dut (output logic [31:0] n);
  typedef logic [q::C.a-1:0] a_t;
  assign n = $bits(a_t);
endmodule
