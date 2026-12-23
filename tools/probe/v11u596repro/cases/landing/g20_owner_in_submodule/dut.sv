interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module mid; bus i(); a u(.p(i)); endmodule
module top; mid m1(); mid m2(); endmodule
