module top;
  integer n;
  initial begin
    n = 0;
    for (byte unsigned i = 5; i > 4; i = i + 1) n = n + 1;
  end
endmodule
