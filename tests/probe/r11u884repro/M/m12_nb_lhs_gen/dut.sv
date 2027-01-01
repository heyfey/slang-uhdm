module mem;
  for (genvar g = 0; g < 2; g++) begin : row
    logic [3:0] v;
  end
endmodule
module top (input logic clk, output logic [3:0] y);
  mem i_mem ();
  always_ff @(posedge clk) i_mem.row[1].v <= 4'h1;
  assign y = 4'h0;
endmodule
