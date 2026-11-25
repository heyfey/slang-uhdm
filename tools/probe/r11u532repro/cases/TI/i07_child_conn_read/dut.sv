interface bi; logic v; modport agent(input v); endinterface
module c(bi.agent p); logic w; assign w = p.v; endmodule
module a(bi.agent p); logic x; assign x = p.v; c u(.p(p)); endmodule
module top; endmodule
