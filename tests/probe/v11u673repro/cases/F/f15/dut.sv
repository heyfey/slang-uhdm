module top;
  int r;
  initial begin
    r = 0;
    if (type(shortreal) == type(shortreal)) r = 1;
  end
endmodule
