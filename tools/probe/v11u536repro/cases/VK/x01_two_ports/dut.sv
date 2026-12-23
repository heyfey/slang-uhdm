interface ta; logic [3:0] q; modport mp(input q); endinterface
interface tb; logic [3:0] r; endinterface
interface fi(ta.mp t, tb u); logic [3:0] d; assign d = t.q ^ u.r; endinterface
module top; endmodule
