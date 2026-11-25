interface pi #(parameter int W = 3); logic [W-1:0] v; modport m(input v); endinterface
module a #(parameter int N = 2)(pi.m p[N]); logic [2:0] r; assign r = p[N-1].v; endmodule
module top; endmodule
