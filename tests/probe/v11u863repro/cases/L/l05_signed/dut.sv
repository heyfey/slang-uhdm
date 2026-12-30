module mL_l05 (output logic [7:0] o);
  localparam C = 1;
  parameter P = 5;
  logic signed [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
