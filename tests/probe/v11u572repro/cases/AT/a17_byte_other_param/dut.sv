// v11u572 § atomTypedLitElabAdjust572: attack case
module dut (output int o);
  parameter byte P = 2'b11;
  parameter int Q = P + 1;
  assign o = Q;
endmodule
