// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  parameter shortint P = 3'b100;
  logic [P-1:0] v;
  assign v = '0;
  assign o = v[0];
endmodule
