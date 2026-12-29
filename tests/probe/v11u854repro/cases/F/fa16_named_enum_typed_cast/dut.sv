module top;
  int x;
  initial begin : blk
    typedef enum bit [2:0] {A = 3'd1, B = 3'd4} st_t;
    st_t ii;
    ii = st_t'(x);
  end
endmodule
