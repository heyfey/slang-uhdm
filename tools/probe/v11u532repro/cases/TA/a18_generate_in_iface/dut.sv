interface gi #(parameter int N = 2); logic [N-1:0] v; for (genvar i = 0; i < N; i++) begin : g logic w; assign w = v[i]; end endinterface
module a(gi p); logic r; assign r = p.g[1].w; endmodule
module top; endmodule
