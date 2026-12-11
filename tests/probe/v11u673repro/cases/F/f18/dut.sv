module top;
  typedef enum {X, Y} e_t;
  int r;
  initial begin
    r = 0;
    if (type(e_t) == type(int)) r = 1;
  end
endmodule
