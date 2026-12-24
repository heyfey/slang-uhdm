module top (output logic [31:0] o);
  assign o = {4'd1 << 3, 4'd0};
endmodule
