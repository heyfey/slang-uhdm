module sub #(parameter logic [0:4] G = 5'd0) ();
endmodule
module top();
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
localparam bit A = 1'b0;
localparam bit B = 1'b1;
localparam s_t P = '{ E: 1'b1, M: {A, B, A, B, A} };
parameter s_t F = P;
sub #(.G(F.M)) u();
endmodule
