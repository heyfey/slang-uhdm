interface bi; logic v; modport agent(input v); endinterface
module a(bi.agent p, input logic x, output logic y); assign y = x; endmodule
module top; endmodule
