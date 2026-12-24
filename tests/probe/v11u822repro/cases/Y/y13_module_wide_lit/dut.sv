module top (output logic [31:0] o);
  localparam bit [127:0] P = 128'h1 << 7;
  assign o = 0;
endmodule
