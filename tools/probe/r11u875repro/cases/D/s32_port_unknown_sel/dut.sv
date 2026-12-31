module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  xsub u(.a(P[2:0]), .o(o));
endmodule
