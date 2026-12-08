typedef struct packed { logic [7:0] hi; logic [7:0] lo; } s_t;
module leaf #(parameter int unsigned IX = 3) (input logic [15:0] d, output s_t q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q.hi[IX:0] = d[3:0];
  end
endmodule
module dut (input logic [15:0] d, output s_t q);
  leaf u (.d(d), .q(q));
endmodule
