module top (output logic [31:0] o);
  localparam int unsigned D = 128;
  localparam bit [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
