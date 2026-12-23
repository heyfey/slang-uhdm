module m #(parameter A = 8'd1) (output [63:0] o);
  localparam P = A << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m u(.o(o));
  defparam u.A = 4'd5;
endmodule
