interface bus #(parameter int W = 8); logic [W-1:0] d; logic v; endinterface
module a(interface p); assign p.v = 1'b1; endmodule
module top; bus #(.W(16)) i(); a u(.p(i)); endmodule
