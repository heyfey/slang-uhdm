module top;
  int r;
  initial begin
    r = 0;
    if (type(string) == type(string)) r = 1;
  end
endmodule
