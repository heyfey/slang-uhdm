module sub;
  logic \y ;
endmodule

module top;
  logic b;
  sub \c ();
  initial begin
    b = \c . \y ;
  end
endmodule
