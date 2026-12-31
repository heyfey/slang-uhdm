module top(input logic [7:0] n, output logic o);
  parameter logic [7:0] P = 8'h3C;
  assign o = n[P & 8'h3];
endmodule
