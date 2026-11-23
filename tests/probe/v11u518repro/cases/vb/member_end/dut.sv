// § hpLitIdxElemBitSel518: verifier grid vb case member_end (tools/probe/v11u518repro/README.md)
typedef struct packed { logic [3:0] x; logic [3:0] z; } s_t;
interface bif(); s_t s; endinterface
module top(input s_t a, output logic [3:0] y); bif f[2](); assign f[1].s = a; assign y = f[1].s.x; endmodule
