localparam longint P = 255;
module top (output logic [16-1:0] o);
  assign o = 8'(P) - 8'd1;
endmodule
