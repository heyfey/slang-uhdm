module c #(parameter logic [7:0] P = 8'h0) (); endmodule
module top; c #(.P(8'(~4'h3))) u(); endmodule
