module top;
  typedef chandle ch_t;
  int r;
  initial begin
    r = 0;
    if (type(ch_t) == type(int)) r = 1;
  end
endmodule
