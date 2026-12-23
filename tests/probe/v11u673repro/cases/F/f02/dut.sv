module top;
  typedef string str_t;
  int r;
  initial begin
    r = 0;
    if (type(str_t) == type(string)) r = 1;
  end
endmodule
