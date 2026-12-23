module top;
  class C; endclass
  typedef C c_t;
  int r;
  initial begin
    r = 0;
    if (type(c_t) != type(int)) r = 1;
  end
endmodule
