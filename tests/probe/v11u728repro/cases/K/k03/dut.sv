package p;
  typedef struct packed { logic [3:0][7:0] t; logic [15:0] b; } s_t;
  localparam logic [7:0] HI = 8'h99;
  localparam s_t C = '{t: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5};
  localparam s_t L = '{t: 32'hA53CF00F, b: 16'h00A5};
  localparam s_t N = '{t: {{8'hA5, 8'h3C}, {8'hF0, 8'h0F}}, b: 16'h00A5};
  localparam s_t H = '{t: {HI, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5};
endpackage
module dut import p::*; #(parameter s_t P = C) (output logic [15:0] o);
  assign o = P.b;
endmodule
