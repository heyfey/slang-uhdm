module dut (input logic [15:0] d, output logic [15:0] q);
  localparam int IX = 3;
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[IX] = d[b];
  end
endmodule
