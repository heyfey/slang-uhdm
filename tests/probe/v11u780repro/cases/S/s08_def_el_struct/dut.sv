package pk;
  typedef struct packed { logic [1:0] k; logic v; } s_t;
endpackage
module leafm #(parameter type el_t = pk::s_t, parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t [1:0] m;
  assign m = i;
  assign q = m;
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  leafm #(.el_t(logic [2:0])) k (.i(i), .q(q));
endmodule
