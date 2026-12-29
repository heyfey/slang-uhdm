module top;
  int x;
  initial begin
    typedef enum {A, B} st_t;
    st_t ii;
    ii = B;
  end
endmodule
