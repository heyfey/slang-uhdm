module top;
  typedef event ev_t;
  int r;
  initial begin
    r = 0;
    if (type(ev_t) == type(ev_t)) r = 1;
  end
endmodule
