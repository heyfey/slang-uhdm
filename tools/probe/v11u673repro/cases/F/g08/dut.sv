module top;
  typedef logic [3:0] la_t[2];
  typedef bit [3:0] ba_t[2];
  int r;
  initial begin
    r = 0;
    if (type(la_t) == type(ba_t)) r = 1;
  end
endmodule
