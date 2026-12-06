typedef struct packed { logic [3:0] a; logic b; } s_t;
program p(input s_t i, output s_t o);
assign o = i;
endprogram
module top;
s_t x, y;
p u(x, y);
endmodule
