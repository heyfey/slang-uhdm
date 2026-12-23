module m #(parameter A = 8'd1) (output [63:0] o);
  localparam B = A + 8'd0;
  localparam P = B << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m #(.A(8'd1)) u(.o(o));
endmodule
