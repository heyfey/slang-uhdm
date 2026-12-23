module top #(parameter type T = logic [3:0]) (input T [1:0] d, output logic [3:0] q0, output T q1);
  T [1:0] x;
  assign x = d;
  assign q0 = x[0];
  assign q1 = x[1];
endmodule
