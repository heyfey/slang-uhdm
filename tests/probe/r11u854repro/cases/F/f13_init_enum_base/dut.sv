module top;
  int x;
  initial begin
    typedef enum logic [1:0] {A = 2'd1, B = 2'd2} st_t;
    st_t ii;
    ii = st_t'(x);
  end
endmodule
