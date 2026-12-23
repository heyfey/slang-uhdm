module c #(parameter type T = logic [5:0], parameter T Q = 6'h2a)(output wire [31:0] o);
assign o = $unsigned({Q, 4'h3});
endmodule
module top(output wire [31:0] o); c u(.o(o)); endmodule
