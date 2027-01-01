module top;
  logic a;
  sub u(.a(a));
  initial begin
    $display(a, u.v.s);
  end
endmodule
