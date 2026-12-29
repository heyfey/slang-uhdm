module top;
  integer n;
  initial begin
    n = 0;
    for (int unsigned i = 0; i < 3; i = i + 1) n = n + 1;
  end
endmodule
