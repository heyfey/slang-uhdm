module mD_d03 (output logic [7:0] o);
  localparam C = 1, E = 0;
  parameter P = 5;
  logic [7:0] y;
  assign y = C ? (E ? 1 : P) : 2;
  assign o = 8'd0;
endmodule
