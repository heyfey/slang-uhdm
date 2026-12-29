module top(input a, output [3:0] z);
  logic [3:0] v [0:1];
  assign v[0] = {4{a}};
  assign z = v[0];
endmodule
