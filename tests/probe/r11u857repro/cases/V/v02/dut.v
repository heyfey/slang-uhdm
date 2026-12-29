module top(a, z);
  input a;
  output [3:0] z;
  logic v;
  assign v = a;
  assign z = {4{v}};
endmodule
