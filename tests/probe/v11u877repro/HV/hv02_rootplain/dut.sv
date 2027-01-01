module sub;
  logic s;
endmodule

module top;
  logic b;
  sub cd ();
  initial begin
    b = $root.top.cd.s;
  end
endmodule
