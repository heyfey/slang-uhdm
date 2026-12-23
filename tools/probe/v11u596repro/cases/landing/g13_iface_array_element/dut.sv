interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module top; bus i[2](); a u0(.p(i[0])); a u1(.p(i[1])); endmodule
