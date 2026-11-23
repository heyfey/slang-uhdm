module top #(parameter type T = logic [3:0], parameter type U = T [1:0]) (input U [2:0] d, output U [2:0] q);
  U [2:0] x;
  assign x = d;
  assign q = x;
endmodule
