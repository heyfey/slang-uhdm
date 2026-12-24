module m #(parameter A = 4) (output logic [7:0] o); localparam B = ~A; assign o = B; endmodule
module mid (output logic [7:0] o); m u(o); endmodule
module top; localparam P = 6; logic [7:0] o; mid x(o); defparam x.u.A = P; endmodule
