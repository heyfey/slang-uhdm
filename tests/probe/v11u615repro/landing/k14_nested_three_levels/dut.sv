module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module l2 #(parameter X = 2) (output logic [7:0] o); m #(.A(X)) u(o); endmodule
module l1 #(parameter Y = 3) (output logic [7:0] o); l2 #(.X(Y)) u(o); endmodule
module top; logic [7:0] o; l1 #(.Y(4'd5)) u(o); endmodule
