module top;
  int x;
  typedef struct packed {struct packed {logic [1:0] p;} in; int b;} st_t;
  initial begin
    st_t ii;
    ii.b = x;
  end
endmodule
