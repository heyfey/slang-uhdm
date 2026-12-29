module top;
  int x;
  typedef logic [3:0] d_t;
  initial begin
    typedef d_t [1:0] st_t;
    st_t ii;
    ii[0] = x;
  end
endmodule
