module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module hold #(parameter int W = 1) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W:0] a; } n_t;
  typedef struct packed { n_t a; logic [W:0] b; } s_t;
  leaf #(.T(s_t)) u (.i(i), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] p);
  hold #(.W(1)) h (.i(i), .o(o));
  hold #(.W(1)) k (.i(i), .o(p));
endmodule
