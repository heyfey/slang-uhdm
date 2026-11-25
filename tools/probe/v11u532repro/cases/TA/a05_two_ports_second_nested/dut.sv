interface ty; logic q; endinterface
interface ok; logic v; endinterface
interface fi(ty t); logic d; endinterface
module a(ok o, fi p); logic r, s; assign r = p.d; assign s = o.v; endmodule
module top; endmodule
