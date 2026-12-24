module sub #(parameter int P = 'b01) ();
endmodule
module top;
  sub u1();
  defparam u1.P = 1;
endmodule
