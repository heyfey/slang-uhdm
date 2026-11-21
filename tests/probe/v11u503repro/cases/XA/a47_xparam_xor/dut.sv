module top(output logic [3:0] o);
  parameter P = 4'd3;
  parameter Q = 'x;
  assign o = P ^ Q;
endmodule
