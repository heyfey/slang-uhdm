module ff2 #(parameter int W = 1) (input logic [W-1:0] d, input logic [W-1:0] e, output logic [W-1:0] q);
  assign q = d ^ e;
endmodule
module dut  (input logic [7:0] a, output logic [7:0] o);
  localparam int WB = 2; localparam int BB = 2; for (genvar g = 0; g < 2; g++) begin : gg ff2 #(.W(BB)) u (.d(a[g+WB +: BB]), .e(2'd0), .q(o[g*2 +: 2])); end
endmodule
