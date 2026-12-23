module top(output wire [31:0] o);
typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
assign o = $unsigned({s_t'(4'h9), 4'h3});
endmodule
