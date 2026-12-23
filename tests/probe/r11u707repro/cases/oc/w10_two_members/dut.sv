module top();
typedef logic [0:4] f_t;
typedef logic [7:0] g_t;
typedef struct packed { logic E; f_t M; g_t N; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam s_t P = '{ E: 1'b1, M: {A && B, B || A, 1'b1, 1'b1, A}, N: {A == B, 4'hA} };
endmodule
