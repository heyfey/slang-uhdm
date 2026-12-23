typedef struct packed { logic [2:0] a; logic b; } s_t;
module sub(output s_t o); assign o = '0; endmodule
module top(output s_t o); if (0) begin : g sub u(.o(o)); end endmodule
