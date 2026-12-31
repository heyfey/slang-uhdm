module top(input [10:0] v, output o);
  parameter [3:0] P = 8;
  if (P == 8) begin : g
    assign o = v[0];
  end
endmodule
