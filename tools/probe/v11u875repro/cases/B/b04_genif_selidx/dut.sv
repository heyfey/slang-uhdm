module top(input [10:0] v, input [3:0] w, output [3:0] o);
  parameter [3:0] P = 8;
  if (1) begin : g
    assign o = v[P[2:0]];
  end
endmodule
