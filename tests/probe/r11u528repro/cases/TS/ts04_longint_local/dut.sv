module top (output logic [31:0] z);
  localparam logic [3:0][31:0] T = {32'd9, 32'd8, 32'd7, 32'd6};
  localparam longint unsigned K = T[2];
  assign z = K;
endmodule
