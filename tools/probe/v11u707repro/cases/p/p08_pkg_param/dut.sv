package pk;
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t PP = '{ E: 1'b1, M: {A || B, 1'b1, 1'b0, 1'b1, 1'b1} };
endpackage
module top();
import pk::*;
localparam s_t P = '{ E: 1'b1, M: {A && B, PP.E, 1'b0, 1'b1, 1'b1} };
logic [0:4] o;
assign o = PP.M;
endmodule
