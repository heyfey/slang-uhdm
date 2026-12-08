module top  (input logic [31:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  localparam logic [31:0] P = 32'h12345678;
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{P[g*4 +: 4], b_i};
    assign o[g] = m;
  end
endmodule
