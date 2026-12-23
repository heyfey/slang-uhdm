module m #(parameter A = 8'd1) (output [63:0] o);
  localparam P = A << 2;
  assign o = P;
endmodule
module mid #(parameter A = 8'd1) (output [63:0] o);
  m #(.A(A)) u(.o(o));
endmodule
module top(output [63:0] o);
  mid #(.A(4'd5)) u(.o(o));
endmodule
