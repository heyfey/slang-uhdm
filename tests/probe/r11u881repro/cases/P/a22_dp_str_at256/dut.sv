module top;
  defparam u.P = "HELLO_WORLD_BOY_THIS_IS_LONG";
  sub u();
endmodule

module sub;
  parameter [255:0] P = 256'h0;
endmodule
