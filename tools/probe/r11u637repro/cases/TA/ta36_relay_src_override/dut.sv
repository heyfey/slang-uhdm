typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module mid #(parameter type T = s_t) (input T i, output logic [3:0] o);
  leaf #(.T(T)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  mid #(.T(s_t)) m (.i(i), .o(o));
endmodule
