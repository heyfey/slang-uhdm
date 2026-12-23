module inner(output o, input i);
  assign o = i;
endmodule
module top;
  logic [1:0] a, b, y, z;
  for (genvar g = 0; g < 2; g++) begin : gb
    inner u_a (.o(y[g]), .i(a[g])), u_b (.o(z[g]), .i(b[g]));
  end
endmodule
