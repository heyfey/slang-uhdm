module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  if (1) begin : g
    xsub u(.a(P), .o(o));
  end
endmodule
