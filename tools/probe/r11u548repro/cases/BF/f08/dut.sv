package q;
  typedef struct packed { int unsigned a; int unsigned b; } cfg_t;
  localparam cfg_t C = '{a: 4, b: 3};
endpackage
module child #(parameter q::cfg_t K = q::C) (output logic [31:0] n);
  typedef logic [K.b-1:0] b_t;
  localparam int unsigned NB = $bits(b_t);
  assign n = NB;
endmodule
module dut (output logic [31:0] n);
  child #(.K('{a: 2, b: 9})) u (.n(n));
endmodule
