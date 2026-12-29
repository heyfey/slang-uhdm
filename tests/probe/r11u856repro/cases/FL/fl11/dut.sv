module top;
  integer n;
  initial begin
    n = 0;
    for (byte a = 0, shortint b = 0; a < 3; a = a + 1) n = n + b;
  end
endmodule
