module top(input logic [7:0] a, output logic [7:0] y);
  parameter N = 3;
  localparam logic [-N+7:-N] P = 8'h3c;
  logic [-N+7:-N] v;
  assign v = a ^ P;
  assign y = v;
endmodule
