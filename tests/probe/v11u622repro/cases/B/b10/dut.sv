module dut (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 2; b++) begin : g
    localparam int K = 3;
    assign q[K+b] = d[b];
  end
endmodule
