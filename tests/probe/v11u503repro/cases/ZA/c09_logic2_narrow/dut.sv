module top(output logic [1:0] o);
  parameter logic [1:0] P = 4'b1x0x;
  assign o = P;
endmodule
