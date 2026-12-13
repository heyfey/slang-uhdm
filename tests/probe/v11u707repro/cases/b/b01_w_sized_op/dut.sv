module top();
typedef logic [0:4] f_t;
typedef struct packed { logic [7:0] W; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t P = '{ W: 8'h0, M: {A && B, 1'b1} };
endmodule
