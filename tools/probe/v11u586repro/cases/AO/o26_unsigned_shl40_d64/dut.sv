module leaf #(parameter WD = 64'h0) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  leaf #(.WD($unsigned(1 << 40))) u_leaf (.y(q));
endmodule
