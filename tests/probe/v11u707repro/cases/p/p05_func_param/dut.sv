module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
function automatic bit f(int x); return x > 2; endfunction
localparam bit F = f(3);
localparam bit B = 1'b1;
localparam s_t P = '{ E: 1'b1, M: {F && B, 1'b1, 1'b0, 1'b1, 1'b1} };
endmodule
