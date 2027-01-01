module sub;
  logic s;
endmodule

module top;
  logic b;
  sub u[3:0] ();
  initial begin
    b = u[1 + 1].s;
  end
endmodule
