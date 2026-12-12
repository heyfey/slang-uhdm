package p;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } st_t;
endpackage
module m import p::*; (input st_t x, output st_t y [2]);
  if (1) begin : gg
    wire st_t arr [2];
    assign arr = '{x, ~x};
    assign y = arr;
  end
endmodule
module top import p::*; (input st_t x, output st_t y [2]);
  m u (.x(x), .y(y));
endmodule
