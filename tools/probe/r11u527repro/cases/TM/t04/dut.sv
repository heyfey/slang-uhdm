interface bi; logic v; modport agent(input v); endinterface
module a(bi.agent p); endmodule
module b(bi.agent p); a u(.p(p)); endmodule
module top; bi i(); endmodule
