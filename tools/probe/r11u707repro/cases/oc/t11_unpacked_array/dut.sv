module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t P = '{ M: {A && B, A || B, 1'b1, 1'b1}, E: 1'b1 };
localparam s_t U [2] = '{'{ E: 1'b1, M: {A && B, A || B, 1'b1, 1'b1}}, '{ E: 1'b0, M: {!A, B, 1'b1, 1'b1}}};
endmodule
