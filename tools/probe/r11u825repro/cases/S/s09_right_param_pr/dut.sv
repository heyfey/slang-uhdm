module top (output logic [31:0] o);
  localparam int W = 6;
  initial o = $right(logic [W-1:0]);
endmodule
