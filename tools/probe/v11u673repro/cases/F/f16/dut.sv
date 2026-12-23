module top;
  typedef logic [3:0] n_t;
  typedef n_t [1:0] w_t;
  int r;
  initial begin
    r = 0;
    if (type(w_t) == type(logic [7:0])) r = 1;
  end
endmodule
