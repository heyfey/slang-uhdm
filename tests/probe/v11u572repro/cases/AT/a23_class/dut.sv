// v11u572 § atomTypedLitElabAdjust572: attack case
class C;
  localparam byte P = 2'b11;
endclass
module dut (output logic o);
  assign o = 1'b0;
endmodule
