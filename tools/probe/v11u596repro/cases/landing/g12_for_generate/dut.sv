interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module top; for (genvar k = 0; k < 2; k++) begin : g bus i(); a u(.p(i)); end endmodule
