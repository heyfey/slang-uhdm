module mF_f10 (output logic [7:0] o);
  localparam C = 1;
  localparam P = $bits(logic [4:0]);
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
