module top;
  int r;
  initial begin
    r = 0;
    if (type(4'sd3) == type(int)) r = 1;
  end
endmodule
