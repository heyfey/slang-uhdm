package p;
  typedef struct packed { logic [3:0][7:0] t; bit [15:0] b; int unsigned n; } s_t;
  localparam s_t C = '{t: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5, n: 8};
  localparam s_t L = '{t: 32'hA53CF00F, b: 16'h00A5, n: 8};
  function automatic s_t f(s_t c); f = c; f.b = c.b | 16'h1000; endfunction
  localparam s_t D = f(C);
endpackage
module dut #(parameter p::s_t P = p::C) (input logic [1:0] i, input logic [2:0] j, output logic o);
  always_comb begin : blk
    if (i == 2'd1) o = P.t[i][j];
    else o = 1'b0;
  end
endmodule
