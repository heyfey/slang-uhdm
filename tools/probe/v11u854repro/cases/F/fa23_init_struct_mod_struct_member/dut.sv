module top;
  int x;
  typedef struct packed {logic [1:0] p;} in_t;
  initial begin
    typedef struct packed {in_t a; int b;} st_t;
    st_t ii;
    ii.b = x;
  end
endmodule
