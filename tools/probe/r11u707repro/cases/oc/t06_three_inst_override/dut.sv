module sub #(parameter bit A = 1'b0) ();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit B = 1'b1;
localparam s_t P = '{ E: 1'b1, M: {A && B, A || B, 1'b1, 1'b1} };
endmodule
module top();
sub #(.A(1'b1)) u0();
sub u1();
sub #(.A(1'b0)) u2();
endmodule
