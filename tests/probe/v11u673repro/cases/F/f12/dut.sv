module top;
  int r;
  initial begin
    r = 0;
    if (type(time) == type(time)) r = 1;
  end
endmodule
