module c #(parameter P = 32'h00010000) (); endmodule
module top; localparam logic [15:0] M = 16'hfff0; c #(.P(32'(~M + 1'b1))) u(); endmodule
