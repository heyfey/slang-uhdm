module top;
  parameter logic [7:0] P = 200;
  parameter logic [7:0] Q = 3;
  parameter int W = 8;
  logic [16-1:0] o;
  assign o = 8'(P) - 8'd1;
endmodule
