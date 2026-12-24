module m #(parameter A = 4'd15) (output logic [7:0] o); localparam B = A + 4'd1; endmodule
module top; logic [7:0] o; m #(.A(20)) u(o); endmodule
