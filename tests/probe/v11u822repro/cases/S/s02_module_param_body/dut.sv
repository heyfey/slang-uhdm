module top (output logic [31:0] o);
  parameter int unsigned D = 128;
  parameter bit [D-1:0] P = D'(1'b1) << 7;
  assign o = D;
endmodule
