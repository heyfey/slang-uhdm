module top(output wire [31:0] o);
typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t; localparam s_t P = '{a:2'd2, b:2'd1}; localparam s_t Q = P;
assign o = $unsigned({Q, 4'h3});
endmodule
