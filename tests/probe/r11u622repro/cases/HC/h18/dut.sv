module ff2 #(parameter int W = 1) (output logic [W-1:0] q);
  assign q = '0;
endmodule
module dut (output logic [7:0] a);
  localparam int WB = 2;
  localparam int BB = 2;
  ff2 #(.W(BB)) u (.q(a[WB +: BB]));
endmodule
