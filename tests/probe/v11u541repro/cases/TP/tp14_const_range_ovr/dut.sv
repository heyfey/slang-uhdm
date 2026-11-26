module leaf #(parameter type T = logic) (input T [3:0] i, output T o);
  assign o = i[0];
endmodule
module dut (input logic [15:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
