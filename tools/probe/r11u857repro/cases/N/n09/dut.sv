module top(a, z);
  input a;
  output z;
  logic [3:0] v;
  assign v = {4{a}};
  assign z = v[0];
endmodule
