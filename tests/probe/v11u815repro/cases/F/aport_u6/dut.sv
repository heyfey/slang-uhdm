module c (input logic [7:0] i, output logic [7:0] q); assign q = i; endmodule
module m #(parameter A = 4'd15) (output logic [7:0] o);
  localparam B = A + 1; c u2(.i(B), .q(o));
endmodule
module top; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
