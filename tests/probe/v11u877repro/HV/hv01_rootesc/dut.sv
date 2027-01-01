module sub;
  logic s;
endmodule

module top;
  logic b;
  sub \c.d ();
  initial begin
    b = $root.top.\c.d .s;
  end
endmodule
