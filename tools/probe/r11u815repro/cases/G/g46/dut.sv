module m #(parameter A = 4'd15) (output logic [7:0] o); localparam B = A + 4'd1; endmodule
module top; localparam P = 6; logic [7:0] o; m u(o); defparam u.A = P; endmodule
