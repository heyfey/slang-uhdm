module top;
  int x;
  initial begin
    typedef struct packed {logic [1:0] in; int b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule
