typedef struct packed { logic [7:0] hi; logic [7:0] lo; } s_t;
module leaf #(parameter int unsigned IX = 3) (input s_t d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[b] = d.hi[IX];
  end
endmodule
module dut (input s_t d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
