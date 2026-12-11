module top;
  int r;
  initial begin
    r = 0;
    if (type(byte) == type(bit signed [7:0])) r = 1;
  end
endmodule
