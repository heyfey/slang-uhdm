package p;
typedef struct packed { logic [1:0] f; logic g; } w_t;
endpackage
module top(input p::w_t a, output b);
  assign b = a;
endmodule
