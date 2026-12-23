parameter W = 5'd31 - 5'd24;
module c; function automatic logic [W:0] f(); return 0; endfunction logic [W:0] v; assign v = f(); endmodule
module top; c u(); endmodule
