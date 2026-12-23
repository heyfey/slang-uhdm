interface ifc; logic [3:0] o; assign o = '0; endinterface
module top(); if (0) begin : g ifc i0(); end endmodule
