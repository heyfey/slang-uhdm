module leaf #(parameter WD = 32) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  localparam int LW = 5;
  leaf #(.WD($bits(LW))) u_leaf (.y(q));
endmodule
