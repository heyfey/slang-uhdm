interface ta #(parameter W = 4); logic [W-1:0] q; endinterface
interface fi #(parameter W = 8)(ta t); logic [W-1:0] d; assign d = W'(t.q); endinterface
module top; endmodule
