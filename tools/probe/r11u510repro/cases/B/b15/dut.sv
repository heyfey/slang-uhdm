module top #(parameter type T = logic [3:0]) (input logic [7:0] d, output logic [7:0] q);
  T [1:0] x [2];
  assign x[0] = d;
  assign x[1] = d;
  assign q = x[1];
endmodule
