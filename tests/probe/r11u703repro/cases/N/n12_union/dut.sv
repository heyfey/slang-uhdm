package pk;
  typedef union packed { logic [1:0] a; logic [1:0] b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.a = 2'b0;
  assign o = 1'b1;
endmodule
module dut (output logic o);
  leaf #(.T(pk::s_t)) u (.o);
endmodule
