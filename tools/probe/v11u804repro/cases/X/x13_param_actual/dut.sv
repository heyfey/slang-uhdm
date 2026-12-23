module m #(parameter Q = 0) (output [63:0] o);
  assign o = Q;
endmodule
module top(output [63:0] o);
  localparam A = 8'd3;
  m #(.Q(A << 4)) u(.o(o));
endmodule
