module top(a, z);
  input a;
  output [3:0] z;
  logic [3:0] z;
  assign z = {4{a}};
endmodule
