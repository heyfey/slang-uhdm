module leaf #(parameter type T = logic) (input T [1:0][1:0] i, output T o);
  assign o = i[1][0];
endmodule
module dut (input logic [11:0] i, output logic [2:0] o);
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
