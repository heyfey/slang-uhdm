module t;
  import "DPI-C" function void f(input int i []);
  int a [2];
  initial f(a);
endmodule
