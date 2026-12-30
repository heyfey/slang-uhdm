package pkg; parameter PP = 7; typedef enum logic [1:0] {Q0, Q1} q_t; endpackage
module top(input logic a, input logic c, input logic [3:0] v, output logic b);
  parameter P = 2;
  localparam LP = 1;
  parameter [3:0] PV = 4'd5;
  parameter [7:0] PR8 = 5;
  parameter int PI = 5;
  parameter [3:0] PF = '1;
  parameter [3:0] PA = 4'd3;
  parameter [1:0] PB = PA;
  parameter [79:0] PW = 80'h1_0000_0000_0000_0003;
  parameter signed [7:0] PSN = -3;
  typedef enum logic [1:0] {E0, E1} e_t;
  logic [3:0] w;
  logic [1:0] idx;
  int k1 = 3;
  function automatic int f(input int x); return x + 1; endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    localparam GL = i + 1;
    foo u1(.x(GL));
  end
endmodule
