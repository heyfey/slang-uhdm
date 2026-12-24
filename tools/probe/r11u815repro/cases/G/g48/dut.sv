module m #(parameter A = 8'd15) (output logic [7:0] o); localparam B = A + 4'd1; endmodule
module top; logic [7:0] o; m u(o); defparam u.A = 4'd6; endmodule
