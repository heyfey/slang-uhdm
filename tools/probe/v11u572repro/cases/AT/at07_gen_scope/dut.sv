// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  if (1) begin : g
    localparam byte P = 2'b11;
    assign o = P[0];
  end
endmodule
