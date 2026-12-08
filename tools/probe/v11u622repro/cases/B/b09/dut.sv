package p;
  localparam int IX = 3;
endpackage
module dut (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    assign q[p::IX + b] = d[b];
  end
endmodule
