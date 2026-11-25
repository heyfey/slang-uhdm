interface ta; logic [3:0] q; endinterface
interface fi(ta t); logic [3:0] d; assign d = t.q; endinterface
interface gi(ta t); logic [3:0] e; assign e = ~t.q; endinterface
module top;
  ta tt();
  fi f(tt);
endmodule
