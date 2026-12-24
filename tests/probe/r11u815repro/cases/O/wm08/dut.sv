module m #(parameter A = 3'd7) (output logic [7:0] o); localparam B = A + A; assign o = B; endmodule
module top; logic [7:0] o; m #(.A(1)) u(o); endmodule
