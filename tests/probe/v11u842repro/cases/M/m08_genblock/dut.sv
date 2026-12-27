`define LD localparam int X = 1; localparam int I = 2;
module top(output logic [7:0] o [2]);
  for (genvar g = 0; g < 2; g++) begin : gb
    localparam int J0 = g;
    `LD
    localparam int J = 3;
    assign o[g] = 8'(J0 + X + I + J);
  end
endmodule
