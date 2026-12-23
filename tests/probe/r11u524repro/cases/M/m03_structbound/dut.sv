module inner #(parameter type T = logic) (input logic [31:0] d, output logic [7:0] q, output logic [31:0] w);
  typedef struct packed { logic [7:0] dp; T ar; } s_t;
  s_t r;
  assign r = d;
  assign q = r.dp;
  assign w = $bits(s_t);
endmodule
module dut(input logic [31:0] d, output logic [7:0] q, output logic [31:0] w);
  typedef struct packed { logic [1:0] id; logic [7:0] addr; logic valid; } ar_t;
  inner #(.T(ar_t)) i1 (.d(d), .q(q), .w(w));
endmodule
