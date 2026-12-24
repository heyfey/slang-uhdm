module m #(parameter A = 4) (output logic [7:0] o); localparam B = ~A; assign o = B; endmodule
module top; logic [7:0] o; for (genvar i = 0; i < 3; i++) begin : g m u(o); end defparam g[1].u.A = 6; endmodule
