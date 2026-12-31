module top;
  parameter N = 3;
  localparam L = 2;
  typedef enum {E0, E1, E2} e_t;
  logic ['d4 - 'b1 : 0] v01;
  logic ['h4 * 'd2 : 0] v02;
  logic [('d4 + 'd2) : 0] v03;
  logic ['d4 + 'sd3 : 0] v04;
  logic ['d4 << 1 : 0] v05;
  logic [L + 'd4 : 0] v06;
  logic [E2 + 'd4 : 0] v07;
  logic [$clog2('d8) + 'd1 : 0] v08;
  logic [-'sd1 + 'd5 : 0] v09;
  logic [N + 'h1 : 'd1 + 'd0] v10;
  logic [7 : 'd1 + 'b1] v11;
  logic ['o7 + 'd1 : 0] v12;
  logic [4'd4 + 'd2 - 1 : 0] v13;
endmodule
