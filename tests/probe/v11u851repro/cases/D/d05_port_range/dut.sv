`define MK(w) \
  `define WID w
`MK(6)
module top(output logic [`WID-1:0] arm);
  assign arm = `WID;
endmodule
