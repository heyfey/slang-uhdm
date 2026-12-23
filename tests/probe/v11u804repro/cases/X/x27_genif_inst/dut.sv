module m(output [63:0] o);
  localparam P = 8'd3 << 4;
  assign o = P;
endmodule
module top(output [63:0] o);
  if (1) begin : g
    m u(.o(o));
  end
endmodule
