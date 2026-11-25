module top();
  typedef struct packed { logic [15:0] a; logic [3:0] b; logic c; } s_t;
  localparam logic [7:0] A = '0;
  localparam logic [7:0] B = '0;
  localparam logic C = '0;
  localparam s_t S = '{a: A, b: B, c: C};
  s_t v;
  assign v = S;
endmodule
