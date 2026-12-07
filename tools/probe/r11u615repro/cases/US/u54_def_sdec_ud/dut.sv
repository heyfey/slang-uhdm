module m #(parameter A = 4'd4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top;  logic [7:0] o; m #(.A('d5)) u(o); endmodule
