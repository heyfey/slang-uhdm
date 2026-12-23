interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
module leaf(interface p); assign p.v = 1'b1; endmodule
module mid(interface p); leaf l(.p(p)); endmodule
module top; bus i(); mid m(.p(i)); endmodule
