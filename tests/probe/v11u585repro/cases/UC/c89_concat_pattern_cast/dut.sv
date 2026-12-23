module top(output wire [31:0] o);
typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t; localparam s_t Q = '{a:2'd2, b:2'd1};
assign o = $unsigned({4'(Q), 4'h3});
endmodule
