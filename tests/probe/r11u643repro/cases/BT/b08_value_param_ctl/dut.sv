module leaf #(parameter int W = 1) (output logic [31:0] y);
  localparam int unsigned B = W * 2;
  assign y = B;
endmodule
module dut (output logic [31:0] y);
  leaf #(.W(5)) u (.y(y));
endmodule
