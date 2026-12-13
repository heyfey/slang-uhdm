module top();
typedef logic [0:4] f_t;
typedef struct packed { logic F; f_t M; } i_t;
typedef struct packed { logic E; i_t I; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t P = '{ E: 1'b1, I: '{ F: 1'b0, M: {A && B, 1'b1, 1'b0, 1'b1, 1'b1} } };
endmodule
