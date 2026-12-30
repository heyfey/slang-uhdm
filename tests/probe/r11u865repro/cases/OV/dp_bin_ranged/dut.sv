module m(output [5:0] o);
  parameter [5:0] P = 5'b10001;
endmodule
module top(output [5:0] o);
  m u(o);
  defparam u.P = 5'b110;
endmodule
