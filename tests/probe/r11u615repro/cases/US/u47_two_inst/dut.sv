module m #(parameter A = 4) (output logic [7:0] o); localparam B = 1; assign o = 8'd0; endmodule
module top; logic [7:0] o, p; m #(.A(4'd5)) u(o); m #(.A('h7)) v(p); endmodule
