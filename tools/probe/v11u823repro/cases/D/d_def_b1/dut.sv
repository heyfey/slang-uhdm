module sub #(parameter int P = 'b1) ();
endmodule
module top;
  sub u1();
  sub u2();
  defparam u2.P = 'b1;
endmodule
