module m #(parameter A = 8'd1) (output [63:0] o);
  localparam P = A << 2;
  assign o = P;
endmodule
module top(output [63:0] o1, output [63:0] o2);
  m #(.A(4'd5)) u1(.o(o1));
  m u2(.o(o2));
endmodule
