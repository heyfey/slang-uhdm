module leaf #(parameter signed WD = 32) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  leaf #(.WD($clog2(8192))) u_leaf (.y(q));
endmodule
