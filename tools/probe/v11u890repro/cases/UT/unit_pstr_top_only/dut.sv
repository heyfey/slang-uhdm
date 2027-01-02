typedef struct packed { logic [1:0] f; logic g; } w_t;
module top(input w_t a, output b);
  assign b = a;
endmodule
