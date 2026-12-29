module top;
  int x;
  typedef logic [1:0] d_t;
  initial begin
    typedef enum d_t {A, B} st_t;
    st_t ii;
    ii = st_t'(x);
  end
endmodule
