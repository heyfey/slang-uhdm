module m #(parameter A = 4) (output logic [7:0] o); localparam L = A + 1; assign o = L; endmodule
module top; logic [7:0] o; m #(.A(4'd5)) u(o); endmodule
