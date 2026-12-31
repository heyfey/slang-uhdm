module top(input logic [7:0] n, output logic o);
  parameter logic [7:0] P = 8'h3;
  assign o = n[P];
endmodule
