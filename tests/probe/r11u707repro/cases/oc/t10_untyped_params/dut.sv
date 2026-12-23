module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam A = 0;
localparam B = 3;
localparam s_t P = '{ E: 1'b1, M: {A && B, A < B, B == 3, 1'b1, 1'b1} };
endmodule
