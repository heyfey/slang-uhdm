module top #(parameter int N = 2, parameter type T = logic [1:0])
  (input T [N-1:0] i, output logic o);
  assign o = i[0][0];
endmodule
