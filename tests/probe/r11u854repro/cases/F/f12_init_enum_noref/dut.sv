module top;
  int x;
  initial begin
    typedef enum {A, B} st_t;
    st_t ii;
    ii = st_t'(x);
  end
endmodule
