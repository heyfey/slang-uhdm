module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module mid (output logic [7:0] o); m #(.A(4'd5)) u(o); endmodule
module top; logic [7:0] o, p; mid a(o); mid b(p); endmodule
