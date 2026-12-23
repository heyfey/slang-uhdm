typedef struct packed { logic [1:0] a; logic b; } s_t;
module top(wire w, s_t s, output logic o = 1'b1, output logic [3:0] p = 4'h5);
endmodule
