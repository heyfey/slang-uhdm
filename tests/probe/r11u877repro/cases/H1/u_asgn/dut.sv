module top;
  logic a, b;
  sub u(.a(a));
  initial begin
    b = u.s;
  end
endmodule
