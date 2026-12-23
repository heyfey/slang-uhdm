// v11u572 § atomTypedLitElabAdjust572: attack case
package pk;
  parameter byte P = 2'b11;
endpackage
module dut (output byte o);
  assign o = pk::P;
endmodule
