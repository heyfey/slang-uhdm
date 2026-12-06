interface bus; logic [7:0] d; logic v; modport m(input d, output v); modport s(output d, input v); endinterface
program pr(interface p); initial p.v = 1'b1; endprogram
module top; bus i(); pr u(.p(i)); endmodule
