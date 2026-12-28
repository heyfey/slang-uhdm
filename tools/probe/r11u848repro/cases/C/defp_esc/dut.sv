// task 848 grid C: a defparam whose path starts with an escaped module name (Icarus escape1.v)
module test ();
  parameter init = 16'h1234;
endmodule
module \$I178 ();
  defparam \$I178 .a.init = 16'h0040;
  test a ();
endmodule
