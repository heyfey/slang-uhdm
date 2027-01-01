module sub;
  logic [3:0] \y.z ;
endmodule

module top;
  logic b;
  sub \c.d ();
  initial begin
    b = \c.d . \y.z [1];
  end
endmodule
