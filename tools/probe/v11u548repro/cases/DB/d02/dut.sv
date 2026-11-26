package q;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 4, b: 3};
endpackage
module dut (output logic [31:0] n);
  logic [q::C.b-1:0] v;
  assign v = '1;
  assign n = $bits(v);
endmodule
