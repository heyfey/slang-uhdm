module top;
  typedef logic signed [3:0] sl_t;
  typedef logic [3:0] ul_t;
  int r;
  initial begin
    r = 0;
    if (type(sl_t) == type(ul_t)) r = 1;
  end
endmodule
