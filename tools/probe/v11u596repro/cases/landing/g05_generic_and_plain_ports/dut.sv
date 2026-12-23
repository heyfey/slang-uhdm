interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module a(input logic clk, interface p, output logic o); assign o = p.v & clk; endmodule
module top; logic clk, o; bus i(); a u(.clk(clk), .p(i), .o(o)); endmodule
