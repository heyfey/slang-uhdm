module m #(parameter A = 32'h0) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top;  logic [7:0] o; m #(.A(300)) u(o); endmodule
