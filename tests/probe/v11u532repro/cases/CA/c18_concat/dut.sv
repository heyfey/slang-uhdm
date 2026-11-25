localparam logic [3:0] A = 4'h5;
module c #(parameter P = 16'h0) (); endmodule
module top; c #(.P(16'({A,A}))) u(); endmodule
