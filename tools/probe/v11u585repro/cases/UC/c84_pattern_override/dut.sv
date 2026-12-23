typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
module c #(parameter s_t Q = 4'b0000)(output wire [31:0] o);
assign o = $unsigned({Q, 4'h3});
endmodule
module top(output wire [31:0] o); c #(.Q('{a:2'd2, b:2'd1})) u(.o(o)); endmodule
