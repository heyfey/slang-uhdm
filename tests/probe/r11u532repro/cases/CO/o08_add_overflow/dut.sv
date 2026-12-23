module c #(parameter P = 32'h0) (); endmodule
module top; localparam logic [7:0] A = 8'hff; c #(.P(32'(A + 8'h01))) u(); endmodule
