module leaf #(parameter type T = logic) (input T i, output logic [3:0] o);
  always_comb o = i;
endmodule
module hold #(parameter int W = 2) (input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [W-1:0] a; logic [1:0] b; } s_t;
  s_t r;
  assign r = i;
  if (W > 1) begin : gb
    leaf #(.T(s_t)) u (.i(r), .o(o));
  end
endmodule
module dut (input logic [3:0] i, output logic [3:0] o);
  hold #(.W(2)) h (.i(i), .o(o));
endmodule
