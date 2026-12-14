module c #(parameter type T = logic, parameter T X = 1'b1) (output logic o);
  assign o = X;
endmodule
module dut (output logic [1:0] o);
  c u0 (.o(o[0]));
  c u1 (.o(o[1]));
endmodule
