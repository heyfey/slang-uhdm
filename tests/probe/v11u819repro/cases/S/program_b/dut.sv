program pg #(parameter int PN = 2) ();
  logic [(PN << 1):0] d;
endprogram
module dut (output logic o);
  pg p ();
  assign o = 1'b0;
endmodule
