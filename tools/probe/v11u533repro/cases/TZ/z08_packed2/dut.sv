module top();
  typedef struct packed { logic [1:0][3:0] a; logic [7:0] b; } s_t;
  localparam logic [1:0][3:0] A = '0;
  localparam logic [0:7] B = '0;
  localparam s_t S = '{a: A, b: B};
  s_t v;
  assign v = S;
endmodule
