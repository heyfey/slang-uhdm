module sub #(parameter type T = logic) (input T [1:0] arr_i, output logic [63:0] o);
  assign o = arr_i[0].x;
endmodule
module top(input logic [191:0] a, output logic [63:0] o);
  typedef struct packed { logic [63:0] x; logic [31:0] y; } my_t;
  sub #(.T(my_t)) d(.arr_i(a), .o(o));
endmodule
