package pk;
  class c;
    typedef struct packed { bit a; bit b; } s_t;
    localparam s_t X = 2'b10;
  endclass
endpackage
module top;
  pk::c h; initial h = new;
endmodule
