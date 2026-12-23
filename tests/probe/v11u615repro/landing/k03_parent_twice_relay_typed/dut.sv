module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module mid #(parameter int W = 3) (output logic [7:0] o); m #(.A(W)) u(o); endmodule
module top; logic [7:0] o, p; mid a(o); mid #(.W(9)) b(p); endmodule
