package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
endpackage
module top (input wire p_pkg::kd_t [1:0] d, output logic [1:0][15:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    assign o[k] = d[k].data;
  end
endmodule
