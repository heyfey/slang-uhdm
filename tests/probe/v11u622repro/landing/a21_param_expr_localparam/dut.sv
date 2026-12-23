module ff2 #(parameter int W = 1) (input logic [W-1:0] d, input logic [W-1:0] e, output logic [W-1:0] q);
  assign q = d ^ e;
endmodule
module dut  (input logic [7:0] a, output logic [7:0] o);
  localparam int K = 1; localparam int WB = K + 1; localparam int BB = 2; ff2 #(.W(BB)) u (.d(a[WB +: BB]), .e(2'd0), .q(o[1:0]));
endmodule
