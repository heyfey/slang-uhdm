module c #(parameter logic [3:0] Q = 4'h1)(output wire [31:0] o);
assign o = $unsigned({Q, 4'h3});
endmodule
module top(output wire [31:0] o); c u(.o(o)); defparam u.Q = 4'hd; endmodule
