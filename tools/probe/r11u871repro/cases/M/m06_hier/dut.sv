// hierarchy: a port range bound that reads a defparam'd parameter.
module sub (d);
  parameter s = 2;
  parameter l = 1;
  input [s-1:l] d;
endmodule
module top (input [3:0] a);
  sub #(4) u (.d(a[3:0]));
  defparam u.l = 0;
endmodule
