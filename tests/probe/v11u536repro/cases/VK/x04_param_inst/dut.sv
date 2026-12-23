interface ta #(parameter W = 4); logic [W-1:0] q; endinterface
interface fi #(parameter N = 2)(ta t); logic [3:0] d; assign d = t.q + N; endinterface
module top;
  ta tt();
  fi #(.N(3)) f(tt);
endmodule
