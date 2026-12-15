package p;
typedef logic [0:4] f_t;
typedef struct packed { logic E; f_t M; } s_t;
parameter bit A = 1'b0;
parameter bit B = 1'b1;
parameter s_t P = '{ E: 1'b1, M: {A, B, A, B, A} };
endpackage
module r1 import p::*; ();
parameter f_t G = P.M;
endmodule
module r2 import p::*; ();
parameter s_t H = P;
endmodule
module top();
r1 u1();
r2 u2();
endmodule
