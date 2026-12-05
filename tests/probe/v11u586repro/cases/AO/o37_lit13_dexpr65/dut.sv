module leaf #(parameter WD = 65'h1 + 1) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  leaf #(.WD(13)) u_leaf (.y(q));
endmodule
