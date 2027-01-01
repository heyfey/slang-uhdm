module top;
  logic a, b;
  sub u[1:0] (.a(a));
  initial begin
    b = u[0].s;
  end
endmodule
