module top (output logic [127:0] o);
  localparam int unsigned D = 128;
  assign o = D'(1'b1) << 7;
endmodule
