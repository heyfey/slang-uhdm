module sub;
  logic \y.z ;
endmodule

module top;
  sub \c.d ();
  initial begin
    \c.d . \y.z = 1'b1;
  end
endmodule
