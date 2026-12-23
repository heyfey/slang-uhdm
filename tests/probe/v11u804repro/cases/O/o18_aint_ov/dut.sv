module m #(parameter int A = 1) (output [63:0] o);
  localparam P = A << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m #(.A(5)) u(.o(o));
endmodule
