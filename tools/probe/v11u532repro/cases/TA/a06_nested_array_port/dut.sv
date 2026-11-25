interface ty; logic q; endinterface
interface fi(ty t); logic d; endinterface
module a(fi p[2]); logic r; assign r = p[0].d; endmodule
module top; endmodule
