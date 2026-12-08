module top (output logic [7:0] o);
  localparam int P = 255;
  assign o = 8'(P) - 8'd1;
endmodule
