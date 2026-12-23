module top #(parameter type T = logic [3:0]) (input T [1:0] d, output T [1:0] q);
  wire T [1:0] x;
  assign x = d;
  assign q = x;
endmodule
