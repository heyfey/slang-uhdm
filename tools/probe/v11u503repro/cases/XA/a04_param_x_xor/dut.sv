module top(output logic [3:0] o);
  parameter logic [3:0] P = 4'b1x01;
  assign o = P ^ 4'd1;
endmodule
