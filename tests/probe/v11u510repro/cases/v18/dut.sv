module top #(parameter type T = logic [1:0]) (input T [1:0][2:0][1:0] d, output T [1:0][2:0][1:0] q);
  T [1:0][2:0][1:0] x;
  assign x = d;
  assign q = x;
endmodule
