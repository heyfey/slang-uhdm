package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
endpackage
module leaf #(parameter int N = 2) (input p_pkg::kd_t [N-1:0] d, output logic [N-1:0][15:0] o);
  for (genvar k = 0; k < N; k++) begin : g
    assign o[k] = d[k].data;
  end
endmodule
module top (input p_pkg::kd_t [1:0] a, input p_pkg::kd_t [2:0] b, output logic [1:0][15:0] x, output logic [2:0][15:0] y);
  leaf u1 (.d(a), .o(x));
  leaf #(.N(3)) u2 (.d(b), .o(y));
endmodule
