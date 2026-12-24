module top (output logic [31:0] o);
  localparam int unsigned D = 128;
  localparam int unsigned N = 32'(D'(1'b1) << 4);
  logic [N-1:0] r;
  assign o = 32'(N);
endmodule
