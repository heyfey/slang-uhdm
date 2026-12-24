program pg #(parameter int PN = 2) ();
  logic [(4'd1 << 3):0] d;
endprogram
module dut (output logic o);
  pg p ();
  assign o = 1'b0;
endmodule
