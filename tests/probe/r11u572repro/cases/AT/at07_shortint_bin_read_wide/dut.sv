// § atomTypedLitElabAdjust572: shortint binary read onto a 32-bit logic
module dut (output logic [31:0] o);
  localparam shortint P = 3'b101;
  assign o = P;
endmodule
