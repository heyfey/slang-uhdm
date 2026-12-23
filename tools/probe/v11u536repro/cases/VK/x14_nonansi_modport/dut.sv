interface ta; logic [3:0] q; modport mp(input q); endinterface
interface fi(t, u); ta.mp t; ta u; logic [3:0] d; assign d = t.q & u.q; endinterface
module top; endmodule
