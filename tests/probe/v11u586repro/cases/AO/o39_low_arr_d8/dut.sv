module leaf #(parameter WD = 8'h0) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  logic [7:0] mem [2:9];
  leaf #(.WD($low(mem))) u_leaf (.y(q));
endmodule
