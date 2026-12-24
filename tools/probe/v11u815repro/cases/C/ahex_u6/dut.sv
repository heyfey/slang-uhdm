module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = A + 'h1; assign o = B;
endmodule
module top; logic [7:0] o; m #(.A(6)) u(o); endmodule
