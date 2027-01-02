module m(d, o);
  parameter s = 4;
  parameter l = 1;
  input [3:0] d;
  output o;
  reg r; always @* case (d) l: r = 1; default: r = 0; endcase
endmodule
module top();
  localparam Q = 0;
  m #(.l(1)) u();
  defparam u.l = 1 - 1;
endmodule
