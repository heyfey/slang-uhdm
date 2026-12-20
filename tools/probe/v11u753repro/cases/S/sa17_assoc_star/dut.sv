module top;
  int r;
  initial begin
    typedef int a_t[*];
    a_t a;
    a[1] = 1;
    r = a[1];
  end
endmodule
