module mD_d02 (output logic [7:0] o);
  localparam C = 0;
  parameter P = 5;
  logic [7:0] y;
  assign y = C ? 0 : P;
  assign o = 8'd0;
endmodule
