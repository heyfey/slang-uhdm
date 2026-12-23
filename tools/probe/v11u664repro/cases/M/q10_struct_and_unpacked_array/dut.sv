typedef struct packed { logic [3:0] a; logic b; } s_t;
module top(output s_t s = '{a: 4'h1, b: 1'b0}, output logic [3:0] arr [2] = '{4'h1, 4'h2});
endmodule
