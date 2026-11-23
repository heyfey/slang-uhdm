// § hpLitIdxElemBitSel518: verifier grid vb case struct_member (tools/probe/v11u518repro/README.md)
typedef struct packed { logic [7:0] x; logic [7:0] z; } s_t;
interface bif(); s_t s; endinterface
module top(input s_t a, output logic y); bif f[2](); assign f[1].s = a; assign y = f[1].s.x[2]; endmodule
