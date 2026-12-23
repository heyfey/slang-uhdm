module leaf #(parameter type T = logic) (input T i, output T o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef union packed { logic [2:0] v; logic [2:0] w; } un_t;
  typedef struct packed { un_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
