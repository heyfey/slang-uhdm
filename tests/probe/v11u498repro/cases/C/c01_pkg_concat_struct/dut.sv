package cp;
  typedef struct packed { logic [3:0] hh; logic [3:0] ll; } cc_t;
  localparam cc_t CC = {4'h3, 4'h9};
endpackage
module top(output logic [3:0] y); assign y = cp::CC.ll; endmodule
