localparam int UX = 3;
module dut (input logic [15:0] d, output logic [15:0] q);
  for (genvar b = 0; b < 1; b++) begin : g
    assign q[UX] = d[b];
  end
endmodule
