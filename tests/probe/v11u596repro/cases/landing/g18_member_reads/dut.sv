interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(interface p, output logic [7:0] o, output logic b); assign o = p.d + 8'd1; assign b = p.d[3]; always_comb p.v = |p.d[7:4]; endmodule
module top; logic [7:0] o; logic b; bus i(); a u(.p(i), .o(o), .b(b)); endmodule
