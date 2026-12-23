package p;
  localparam int IX = 3;
endpackage
module leaf (input logic [15:0] d, output logic [15:0] q);
  import p::*;
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[IX] = d[b];
  end
endmodule
module dut (input logic [15:0] d, output logic [15:0] q);
  leaf u (.d(d), .q(q));
endmodule
