module c #(parameter P = 32'h0) (); endmodule
module top; localparam logic [3:0] A = 4'h3; c #(.P(32'(-A))) u(); endmodule
