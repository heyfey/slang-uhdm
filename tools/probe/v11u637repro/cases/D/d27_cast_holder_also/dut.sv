module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  assign o = i;
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] a; } n_t;
  typedef struct packed { n_t a; logic [1:0] b; } s_t;
  s_t q;
  assign q = s_t'('{a: '{a: i[3:2]}, b: i[1:0]});
  leaf #(.T(s_t)) u (.i(q), .o(o));
endmodule
