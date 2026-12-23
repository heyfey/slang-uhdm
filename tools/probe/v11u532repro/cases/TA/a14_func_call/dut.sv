interface bi; logic [3:0] v; function automatic logic [3:0] get(); return v; endfunction endinterface
module a(bi p); logic [3:0] r; assign r = p.get(); endmodule
module top; endmodule
