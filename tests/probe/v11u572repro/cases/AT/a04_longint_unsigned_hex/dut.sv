// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  localparam longint unsigned P = 8'hF0;
  assign o = 1'b0;
endmodule
