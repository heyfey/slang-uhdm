typedef struct packed { logic [3:0] a; } d_t;
module child #(parameter type T = d_t) (input T i, output T o); assign o = i; endmodule
module top (input d_t i, output d_t o);
  if (1) begin : g
    child c (.i(i), .o(o));
  end
endmodule
