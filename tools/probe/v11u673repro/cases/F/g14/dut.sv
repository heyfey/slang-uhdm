module top;
  typedef string sa_t[2];
  typedef string sb_t[2];
  int r;
  initial begin
    r = 0;
    if (type(sa_t) == type(sb_t)) r = 1;
  end
endmodule
