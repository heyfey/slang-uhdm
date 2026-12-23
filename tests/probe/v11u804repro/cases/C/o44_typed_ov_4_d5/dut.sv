module m #(parameter A = 8'd1) (output [63:0] o);
  localparam logic [9:0] B = A;
  localparam P = B << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m #(.A(4'd5)) u(.o(o));
endmodule
