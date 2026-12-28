module top(output [2:0] o);
  parameter s_ack = 3;
  parameter [s_ack-1:0] Ack_Wait = 2'b 00;
  assign o = Ack_Wait;
endmodule
