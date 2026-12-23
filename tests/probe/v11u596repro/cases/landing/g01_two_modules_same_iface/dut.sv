interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module b(interface p); assign p.d = 8'h5; endmodule
module top; bus i(); a ua(.p(i)); b ub(.p(i)); endmodule
