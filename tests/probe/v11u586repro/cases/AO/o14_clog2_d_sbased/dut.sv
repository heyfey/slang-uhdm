module leaf #(parameter WD = 8'shFF) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  leaf #(.WD($clog2(8))) u_leaf (.y(q));
endmodule
