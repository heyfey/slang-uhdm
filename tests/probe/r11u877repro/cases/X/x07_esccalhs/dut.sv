module sub;
  wire \y.z ;
endmodule

module top;
  logic a;
  sub \c.d ();
  assign a = \c.d . \y.z ;
endmodule
