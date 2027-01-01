module sub;
  logic \y.z ;
endmodule

module top;
  logic b;
  sub \c.d ();
  initial begin
    b = \c.d . \y.z ;
  end
endmodule
