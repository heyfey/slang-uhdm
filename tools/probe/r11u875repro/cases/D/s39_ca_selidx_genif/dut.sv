module top(input [10:0] v, input w, output o);
  parameter logic [3:0] P = 8;
  if (1) begin : g
    assign o = v[P[2:0]];
  end
endmodule
