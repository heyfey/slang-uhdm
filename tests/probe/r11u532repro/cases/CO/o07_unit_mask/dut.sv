parameter bit [15:0] MK = 16'hfff0;
module c #(parameter P = 32'h00010000) (); endmodule
module top; c #(.P(32'(~MK + 1'b1))) u(); endmodule
