module top (input logic [1:0] i, output logic [3:0] o [3]);
  for (genvar k = 0; k < 3; k++) begin : g
    localparam int M = 4;
    assign o[k] = (M)'(1'b1 << i);
  end
endmodule
