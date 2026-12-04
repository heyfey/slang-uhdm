// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output logic o);
  localparam byte P = 2'b01;
  if (P == 1) begin : g
    assign o = 1'b1;
  end else begin : h
    assign o = 1'b0;
  end
endmodule
