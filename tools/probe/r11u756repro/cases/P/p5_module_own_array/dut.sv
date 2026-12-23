module top;
  typedef struct packed {
    integer unsigned a;
    integer unsigned b;
  } s_t;
  localparam s_t C0 = '{a: 1, b: 2};
  localparam s_t C1 = '{a: 3, b: 4};
  localparam s_t [1:0] ALL = {C1, C0};
  localparam s_t L = ALL[1];
  localparam A = L.a;
endmodule
