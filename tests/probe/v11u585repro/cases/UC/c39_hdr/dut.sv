module top #(parameter logic [3:0] Q = 4'h9)(output wire [31:0] o);
assign o = $unsigned({Q, 4'h3});
endmodule
