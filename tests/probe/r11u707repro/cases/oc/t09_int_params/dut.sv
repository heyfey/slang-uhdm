module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam int A = 0;
localparam int B = 3;
localparam s_t P = '{ E: 1'b1, M: {A && B, A < B, B == 3, 2'b11} };
endmodule
