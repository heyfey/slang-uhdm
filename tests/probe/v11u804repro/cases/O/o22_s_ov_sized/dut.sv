module m #(parameter S = 2) (output [63:0] o);
  localparam P = 8'd1 << S;
  assign o = P;
endmodule
module top(output [63:0] o);
  m #(.S(4'd3)) u(.o(o));
endmodule
