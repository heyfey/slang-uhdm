module top;
  int x;
  initial begin
    typedef struct {int a [2]; logic [3:0] b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule
