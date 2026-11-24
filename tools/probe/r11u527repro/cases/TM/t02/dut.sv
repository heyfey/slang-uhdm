interface bi; logic v; modport agent(input v); endinterface
module a(bi.agent p); endmodule
module c(bi p); endmodule
module top; endmodule
