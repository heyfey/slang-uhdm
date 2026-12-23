module top(input logic [7:0] x, output logic [3:0] o);
  logic [3:0] arr [2];
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign arr[g] = x[g*4 +: 4];
  end
  assign o = arr[0];
endmodule
