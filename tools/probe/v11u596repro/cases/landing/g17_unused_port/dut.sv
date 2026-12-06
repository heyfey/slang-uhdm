interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); endmodule
module top; bus i(); a u(.p(i)); endmodule
