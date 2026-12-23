module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top;  logic [7:0] o; m #(.A(64'hFFFF_FFFF_FFFF_FFFF)) u(o); endmodule
