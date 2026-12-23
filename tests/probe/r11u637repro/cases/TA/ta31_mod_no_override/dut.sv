module leaf #(parameter type T = logic [3:0]) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  s_t x;
  assign x = i;
  leaf u (.i(x), .o(o));
endmodule
