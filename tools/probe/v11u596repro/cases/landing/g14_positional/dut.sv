interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p, input logic c); assign p.v = c; endmodule
module top; logic c; bus i(); a u(i, c); endmodule
