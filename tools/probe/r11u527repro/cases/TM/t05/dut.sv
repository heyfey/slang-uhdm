interface bi; logic v; modport agent(input v); endinterface
module a(bi.agent p); endmodule
module top; bi i(); a u(.p(i)); endmodule
