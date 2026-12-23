module leaf #(parameter int unsigned IW = 2) (input logic [IW-1:0] pop, output logic [IW-1:0] o);
  assign o = ~pop;
endmodule
module dut (input logic [3:0] a, output logic [1:0] oa);
  localparam int unsigned IdxWidth = 2;
  leaf #(.IW(2)) ua (.pop(a[IdxWidth-1:0]), .o(oa));
endmodule
