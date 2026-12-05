module leaf #(parameter WD = 128'h0) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q);
  leaf #(.WD(18446744073709551615)) u_leaf (.y(q));
endmodule
