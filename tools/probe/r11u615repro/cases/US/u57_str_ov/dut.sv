module m #(parameter A = "") (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top;  logic [7:0] o; m #(.A("ab")) u(o); endmodule
