interface fi(x); input logic x; logic d; assign d = x; endinterface
module a(fi p); logic r; assign r = p.d; endmodule
module top; endmodule
