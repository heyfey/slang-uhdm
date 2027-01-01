module top;
  logic a;
  sub u(.a(a));
  initial begin
    u.s = 1'b1;
  end
endmodule
