module top(input logic [7:0] n, m, output logic [7:0] o);
  parameter logic [7:0] P = 8'h3C;
  assign o = {7'b0, n[(P & 8'h3) ^ 8'h1]};
endmodule
