module b(input i, output o);
  `T [1:0] q;
  assign q = {i, i};
  assign o = q[0];
endmodule
