localparam logic [7:0] A = 8'hf0;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(signed'(A))) u(); endmodule
