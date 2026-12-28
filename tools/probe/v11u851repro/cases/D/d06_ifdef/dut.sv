`define MK \
  `define HAVE_IT
module top(output logic [3:0] arm);
`MK
`ifdef HAVE_IT
  assign arm = 4'd9;
`else
  assign arm = 4'd1;
`endif
endmodule
