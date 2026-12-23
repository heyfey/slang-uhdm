typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
module dut (output logic [31:0] n);
  localparam cfg_t L = '{a: 5, b: 2};
  typedef logic [L.a-1:0] a_t;
  assign n = $bits(a_t);
endmodule
