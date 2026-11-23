module inner(output o, input i);
  assign o = i;
endmodule
module top;
  logic [1:0] a, b, y, z;
  inner u_a[1:0] (.o(y), .i(a)), u_b[1:0] (.o(z), .i(b));
endmodule
