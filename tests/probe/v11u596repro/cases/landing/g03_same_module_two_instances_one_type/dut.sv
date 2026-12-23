interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module top; bus i(); bus j(); a u1(.p(i)); a u2(.p(j)); endmodule
