typedef struct packed { logic [3:0] x; logic [3:0] y; } s_t;
interface bif(); wire s_t s; wire s_t r; modport mp(input s, output r); endinterface
module leaf(input s_t i, output s_t o); assign o = i; endmodule
module mid(bif.mp p); leaf u(.i(p.s), .o(p.r)); endmodule
module top(input s_t x, output s_t y); bif b(); assign b.s = x; assign y = b.r; mid m(.p(b)); endmodule
