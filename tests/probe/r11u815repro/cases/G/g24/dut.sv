module m #(parameter A = 4'd15) (output logic [7:0] o); localparam B = A + 4'd1; assign o = B; endmodule
module top; logic [7:0] o; if (1) begin : g m u(o); end defparam g.u.A = 6; endmodule
