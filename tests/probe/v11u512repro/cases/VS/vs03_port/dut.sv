typedef struct packed signed { logic [3:0] hi; logic [3:0] lo; } b_t;
module sub(input b_t i, output b_t o); assign o = i; endmodule
module top(input b_t i, output b_t o);
  sub u(.i(i), .o(o));
endmodule
