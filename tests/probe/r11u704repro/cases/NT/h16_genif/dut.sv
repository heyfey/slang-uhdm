package p_pkg;
  typedef struct packed { logic [15:0] data; logic valid; } kd_t;
endpackage
module top (input p_pkg::kd_t [1:0] d, output logic [1:0][15:0] o);
  if (1) begin : g
    assign o[0] = d[0].data;
  end
  assign o[1] = d[1].data;
endmodule
