module top;
  int x;
  initial begin
    typedef struct packed {struct packed {logic [1:0] p;} in; int b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule
