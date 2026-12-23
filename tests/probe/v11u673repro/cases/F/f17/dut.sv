module top;
  typedef int myint;
  int r;
  initial begin
    r = 0;
    if (type(myint) == type(int)) r = 1;
  end
endmodule
