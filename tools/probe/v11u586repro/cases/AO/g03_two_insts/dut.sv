module leaf #(parameter WD = 32, parameter SG = 16) (output logic [7:0] y);
  assign y = 8'd0;
endmodule
module dut (output logic [7:0] q, output logic [7:0] r);
  leaf #(.WD($clog2(8192)), .SG($signed(13))) u_a (.y(q));
  leaf #(.WD($unsigned(3 * 4)), .SG(7)) u_b (.y(r));
endmodule
