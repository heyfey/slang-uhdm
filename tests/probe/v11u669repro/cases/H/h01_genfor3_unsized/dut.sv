module leaf #(parameter int W = 4) (input logic [W-1:0] a, output logic [W-1:0] y);
  assign y = a + 'd1;
endmodule
module dut (input logic [7:0] i, output logic [7:0] o [3]);
  for (genvar g = 0; g < 3; g++) begin : gl
    localparam int K = g + 'h2;
    leaf #(.W(8)) u (.a(i + K), .y(o[g]));
  end
endmodule
