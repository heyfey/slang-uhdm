localparam real R = 2.5;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(int'(R))) u(); endmodule
