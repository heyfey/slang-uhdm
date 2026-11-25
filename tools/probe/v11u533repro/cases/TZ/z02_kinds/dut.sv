module top();
  typedef struct packed { logic [7:0] a; logic [7:0] b; logic [7:0] c; logic [7:0] d; logic [7:0] e; } s_t;
  localparam bit [7:0] A = '0;
  localparam logic signed [7:0] B = '0;
  localparam int C = '0;
  localparam logic [7:0] D = 0;
  localparam logic [7:0] E = '0;
  localparam s_t S = '{A, B, C, D, E};
  s_t v;
  assign v = S;
endmodule
