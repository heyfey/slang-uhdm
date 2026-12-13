module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam bit [2:0] V = 3'b101;
localparam s_t P = '{ E: 1'b1, M: {V[2:1] == 2'b10, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
