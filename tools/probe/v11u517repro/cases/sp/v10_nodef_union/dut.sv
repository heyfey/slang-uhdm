package cfg;
  typedef union packed { logic [63:0] a; logic [63:0] b; } cfg_t;
endpackage
module leaf import cfg::*; #(parameter cfg_t P) (output logic [63:0] q);
  assign q = P.a;
endmodule
module dut import cfg::*; (output logic [63:0] q);
  localparam cfg_t P = '{a: 64'd5};
  leaf #(P) u (.q(q));
endmodule
