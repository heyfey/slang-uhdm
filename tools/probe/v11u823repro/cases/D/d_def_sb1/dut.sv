module sub #(parameter int P = 'sb1) ();
endmodule
module top;
  sub u1();
  sub u2();
  defparam u2.P = 5;
endmodule
