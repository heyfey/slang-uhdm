module top(input a, output [3:0] z);
  logic [3:0] v, w;
  assign v = {4{a}};
  assign w = v;
  assign z = w;
endmodule
