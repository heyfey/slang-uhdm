module c #(parameter P = 1) (input logic [7:0] i, output logic [7:0] q); assign q = i + P; endmodule
module m #(parameter A = 4'd15) (output logic [7:0] o);
  logic [7:0] q; c #(.P(A)) u2(.i(8'd0), .q(q)); assign o = q;
endmodule
module top; localparam P = 5; logic [7:0] o; m u(o); defparam u.A = 6; endmodule
