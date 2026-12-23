module top (output logic [8-1:0] o);
  localparam int P = 255;
  assign o = 8'(P) - 8'd1;
endmodule
