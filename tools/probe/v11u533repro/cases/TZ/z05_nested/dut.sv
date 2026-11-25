module top();
  typedef struct packed { logic [3:0] x; logic [3:0] y; } in_t;
  typedef struct packed { in_t i; logic [7:0] b; } s_t;
  localparam logic [3:0] A = '0;
  localparam logic [7:0] B = '0;
  localparam s_t S = '{i: '{x: A, y: A}, b: B};
  s_t v;
  assign v = S;
endmodule
