package p;
  typedef struct packed { logic [3:0][7:0] t; bit [15:0] b; int unsigned n; } s_t;
  localparam s_t C = '{t: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5, n: 8};
  localparam s_t L = '{t: 32'hA53CF00F, b: 16'h00A5, n: 8};
  function automatic s_t f(s_t c); f = c; f.b = c.b | 16'h1000; endfunction
  localparam s_t D = f(C);
endpackage
module m #(parameter p::s_t P = p::D, parameter p::s_t Q = p::C) (input logic [1:0] i, input logic [3:0] j, output logic o, output logic r);
  assign o = Q.t[2][5];
  assign r = Q.t[i][j[2:0]];
endmodule
module dut (input logic [1:0] i, input logic [3:0] j, output logic [2:0] o, output logic [2:0] r);
  for (genvar g = 0; g < 3; g++) begin : gl
    m u (.i(i), .j(j), .o(o[g]), .r(r[g]));
  end
endmodule
