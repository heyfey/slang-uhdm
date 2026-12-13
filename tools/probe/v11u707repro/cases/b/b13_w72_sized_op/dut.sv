module top();
typedef logic [0:4] f_t;
typedef struct packed { logic [71:0] W; logic [7:0] M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t P = '{ W: 72'h0, M: {A && B, A || B} };
endmodule
