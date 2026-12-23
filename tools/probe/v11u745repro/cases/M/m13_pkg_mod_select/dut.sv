package p;
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
parameter bit A = 1'b0;
parameter bit B = 1'b1;
parameter s_t P = '{ E: 1'b1, M: {A, B, A, B, A} };
endpackage
module top import p::*; ();
parameter f_t G = P.M;
endmodule
