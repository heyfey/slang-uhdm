module top(input a, output [3:0] z);
  logic [1:0][3:0] v;
  assign v = {8{a}};
  assign z = v[0];
endmodule
