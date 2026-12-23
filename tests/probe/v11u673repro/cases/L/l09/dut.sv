module top;
  int r;
  initial begin
    r = 0;
    if (type(8'hff) == type(int unsigned)) r = 1;
  end
endmodule
