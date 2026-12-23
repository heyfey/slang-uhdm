module leaf #(parameter type T = logic) (input logic clk, input T i, output T o);
  T q;
  always_ff @(posedge clk) q <= i;
  assign o = q;
endmodule
module dut (input logic clk, input logic [3:0] i, output logic [3:0] o);
  typedef struct packed { logic [1:0] x; logic y; } in_t;
  typedef struct packed { in_t a; logic b; } s_t;
  leaf #(.T(s_t)) u (.clk(clk), .i(i), .o(o));
endmodule
