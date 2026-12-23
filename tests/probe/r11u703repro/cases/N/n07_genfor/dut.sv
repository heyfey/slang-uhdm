package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module leaf #(parameter type T = logic) (output logic o);
  T v;
  always_comb v.a = 1'b0;
  assign o = 1'b1;
endmodule
module dut (output logic [2:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    leaf #(.T(pk::s_t)) u (.o(o[g]));
  end
endmodule
