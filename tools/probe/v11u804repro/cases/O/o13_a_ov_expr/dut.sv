module m #(parameter A = 8'd1) (output [63:0] o);
  localparam P = A << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m #(.A(8'd1 + 8'd2)) u(.o(o));
endmodule
