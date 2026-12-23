interface bus; typedef struct packed { logic [3:0] a; logic [3:0] b; } t; t s; logic v; endinterface
module a(interface p); assign p.v = p.s.a == p.s.b; endmodule
module top; bus i(); a u(.p(i)); endmodule
