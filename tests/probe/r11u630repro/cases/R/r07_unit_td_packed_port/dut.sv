localparam int DW = 2, IW = 4;
typedef logic [IW-1:0] Idx;
module dut(input Idx [DW-1:0] a, output logic [7:0] o);
  assign o = a;
endmodule
