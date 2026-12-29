module top(input a, output [3:0] z);
  reg [3:0] v;
  always @(*) v = {4{a}};
  assign z = v;
endmodule
