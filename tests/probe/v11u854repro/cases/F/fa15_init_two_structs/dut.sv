module top;
  int x;
  initial begin
    typedef struct packed {int a, b;} st_t;
    typedef union packed {int a; int b;} un_t;
    st_t ii;
    un_t jj;
    ii.b = x;
    jj.a = x;
  end
endmodule
