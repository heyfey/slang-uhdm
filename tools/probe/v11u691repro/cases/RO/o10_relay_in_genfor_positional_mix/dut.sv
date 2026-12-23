module leaf #(parameter type T = logic) (input T a, output logic o);
  assign o = ^a;
endmodule
module dut #(parameter int W = 4, parameter type T = logic [W-1:0]) (input T a, output logic [3:0] o);
  for (genvar g = 0; g < 2; g++) begin : gf
    leaf #(T) up (.a(a), .o(o[2*g]));
    leaf #(.T(T)) un (.a(a), .o(o[2*g+1]));
  end
endmodule
