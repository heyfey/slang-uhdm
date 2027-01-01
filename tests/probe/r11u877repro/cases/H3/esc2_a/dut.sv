module sub;
  logic s;
endmodule

module top;
  logic b;
  sub \c.d ();
  initial begin
    b = \c.d .s;
  end
endmodule
