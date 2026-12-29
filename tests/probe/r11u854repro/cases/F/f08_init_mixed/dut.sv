module top;
  int x;
  initial begin
    typedef logic [3:0] v_t;
    typedef struct packed {int a, b;} st_t;
    st_t ii;
    v_t jj;
    ii.b = x;
    jj = 1;
  end
endmodule
