module ff2 #(parameter int W = 1) (input logic [W-1:0] d, input logic [W-1:0] e, output logic [W-1:0] q);
  assign q = d ^ e;
endmodule
module dut  (input logic [7:0] a, output logic [7:0] o);
  localparam int WB = 2; localparam int BB = 2; logic [7:0] w; assign w = a; ff2 #(.W(BB)) u (.d(w[WB +: BB]), .e(2'd0), .q(o[1:0]));
endmodule
