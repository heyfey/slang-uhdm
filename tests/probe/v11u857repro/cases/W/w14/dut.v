`begin_keywords "1800-2017"
module top(input a, output [3:0] z);
  logic [3:0] v;
  assign v = {4{a}};
  assign z = v;
endmodule
`end_keywords
