typedef struct packed { logic [3:0] a; } s_t;
typedef s_t sv_q_t[$];
module top; sv_q_t q; initial q.push_back(4'd1); endmodule
