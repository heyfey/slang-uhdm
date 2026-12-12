module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  always_comb o = i;
endmodule
module hold #(parameter int W = 2) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W-1:0] a; logic [1:0] b; } s_t;
  s_t r;
  assign r = i;
  leaf #(.T(s_t)) u (.i(r), .o(o));
endmodule
module dut (input logic [3:0] i, output logic [3:0] o, output logic [3:0] o2, output logic [3:0] o3);
  hold #(.W(2)) h (.i(i), .o(o));
  hold #(.W(2)) h2 (.i(i), .o(o2));
  hold #(.W(2)) h3 (.i(i), .o(o3));
endmodule
