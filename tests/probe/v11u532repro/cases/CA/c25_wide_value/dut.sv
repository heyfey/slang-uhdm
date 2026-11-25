localparam logic [63:0] A = 64'hffff_ffff_ffff_fff0;
module c #(parameter P = 32'h0) (); endmodule
module top; c #(.P(64'(A))) u(); endmodule
