interface bi; logic v; endinterface
module a(bi p); logic r; assign r = p.v; endmodule
module top; bi i(); a u(.p(i)); endmodule
module b(bi q); logic s; assign s = q.v; endmodule
