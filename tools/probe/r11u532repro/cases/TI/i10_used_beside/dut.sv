interface bi; logic v; modport agent(input v); endinterface
module a(bi.agent p); logic r; assign r = p.v; endmodule
module b(bi.agent p); logic r; assign r = p.v; endmodule
module top; bi i(); b u(.p(i)); endmodule
