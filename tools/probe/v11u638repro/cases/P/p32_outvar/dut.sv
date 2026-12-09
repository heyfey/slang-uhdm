typedef logic [3:0] T;
module top #(parameter int N = 2)(input logic i, output var T [N-1:0] x);
  assign x = {2*4{i}};
endmodule
