interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p, interface q); assign p.v = q.v; endmodule
module top; bus i(); bus j(); a u(.p(i), .q(j)); endmodule
