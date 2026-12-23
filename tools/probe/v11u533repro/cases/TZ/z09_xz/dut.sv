module top();
  typedef struct packed { logic [7:0] a; logic [7:0] b; logic [7:0] c; } s_t;
  localparam logic [7:0] A = 'x;
  localparam logic [7:0] B = 'z;
  localparam logic [7:0] C = '1;
  localparam s_t S = '{a: A, b: B, c: C};
  s_t v;
  assign v = S;
endmodule
