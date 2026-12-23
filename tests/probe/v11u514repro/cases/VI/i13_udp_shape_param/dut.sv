module inner #(parameter P = 0) (output o, input i);
  assign o = i ^ P;
endmodule
module top;
  logic a, b, y, z;
  inner #(1) u_a (y, a), u_b (z, b);
  inner u_c (y, a), u_d (z, b);
endmodule
