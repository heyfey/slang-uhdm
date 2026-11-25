localparam logic [7:0] A = 8'h0f;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(16'(~A))) u(); endmodule
