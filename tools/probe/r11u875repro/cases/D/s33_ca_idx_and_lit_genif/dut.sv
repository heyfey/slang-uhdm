module top(input [10:0] v, input w, output o);
  parameter [3:0] P = 8;
  if (1) begin : g
    assign o = v[P] & 1'b1;
  end
endmodule
