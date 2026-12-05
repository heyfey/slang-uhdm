module leaf #(parameter WD = 32) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  logic [7:0] mem [0:9];
  leaf #(.WD($size(mem))) u_leaf (.y(q));
endmodule
