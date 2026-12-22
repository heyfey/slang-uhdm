module leafm #(parameter type el_t = logic [2:0], parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t [1:0] m;
  assign m = i;
  assign q = m;
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  typedef enum logic [2:0] { E0, E1, E2 } s_t;
  leafm #(s_t) k (.i(i), .q(q));
endmodule
