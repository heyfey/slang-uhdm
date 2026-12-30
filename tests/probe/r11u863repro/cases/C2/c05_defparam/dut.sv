module m (output [7:0] o);
  parameter T = 5;
  localparam C = 1;
  assign o = (C == 1) ? T : 2;
endmodule
module top (output [7:0] o);
  m u(.o(o));
  defparam u.T = 6;
endmodule
