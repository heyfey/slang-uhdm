module top;
  integer n;
  initial begin
    n = 0;
    for (shortint i = 0; i < 3; i = i + 1) n = n + 1;
  end
endmodule
