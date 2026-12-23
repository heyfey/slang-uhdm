package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
endpackage
module leaf (input p_pkg::kd_t [1:0] d, output logic [1:0][15:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    assign o[k] = d[k].data;
  end
endmodule
module top (input p_pkg::kd_t [1:0] a, b, c, output logic [1:0][15:0] x, y, z);
  leaf u1 (.d(a), .o(x));
  leaf u2 (.d(b), .o(y));
  leaf u3 (.d(c), .o(z));
endmodule
