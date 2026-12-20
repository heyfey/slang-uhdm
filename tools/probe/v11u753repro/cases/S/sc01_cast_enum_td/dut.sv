module top;
  int r;
  initial begin
    typedef enum {A, B} e_t;
    e_t e;
    e = e_t'(1);
    r = e;
  end
endmodule
