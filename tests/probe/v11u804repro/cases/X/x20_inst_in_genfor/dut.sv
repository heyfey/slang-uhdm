module m(output [63:0] o);
  localparam P = 8'd3 << 4;
  assign o = P;
endmodule
module top(output [63:0] o[3]);
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.o(o[i]));
  end
endmodule
