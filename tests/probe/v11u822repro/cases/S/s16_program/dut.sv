program pr;
  localparam int unsigned D = 128;
  localparam bit [D-1:0] P = D'(1'b1) << 7;
endprogram
module top (output logic [31:0] o);
  assign o = 0;
endmodule
