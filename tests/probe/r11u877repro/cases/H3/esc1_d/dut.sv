module sub;
  logic \y.z ;
endmodule

module top;
  sub \c.d ();
  initial begin
    $display(\c.d . \y.z );
  end
endmodule
