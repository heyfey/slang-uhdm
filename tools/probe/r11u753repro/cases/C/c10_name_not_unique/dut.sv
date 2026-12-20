package p;
  typedef int i_t;
endpackage
module top;
  int x, y;
  initial begin
    typedef int i_t;
    y = i_t'(x);
  end
endmodule
