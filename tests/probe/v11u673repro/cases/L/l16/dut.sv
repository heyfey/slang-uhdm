module top;
  int r;
  initial begin
    r = 0;
    if (type(12'o17) != type(int unsigned)) r = 1;
  end
endmodule
