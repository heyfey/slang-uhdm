package p;
  typedef struct packed { logic [3:0][7:0] t; logic [15:0] b; } s_t;
  localparam logic [7:0] HI = 8'h99;
  localparam s_t C = '{t: {8'hA5, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5};
  localparam s_t L = '{t: 32'hA53CF00F, b: 16'h00A5};
  localparam s_t N = '{t: {{8'hA5, 8'h3C}, {8'hF0, 8'h0F}}, b: 16'h00A5};
  localparam s_t H = '{t: {HI, 8'h3C, 8'hF0, 8'h0F}, b: 16'h00A5};
endpackage
module dut #(parameter p::s_t P = p::C) (output logic [15:0] o);
  assign o = P.b;
endmodule
module top (output logic [15:0] o [5]);
  dut a (.o(o[0]));
  dut b (.o(o[1]));
  dut #(.P(p::L)) c (.o(o[2]));
  dut #(.P('{t: 32'h1, b: 16'h2})) d (.o(o[3]));
  dut e (.o(o[4]));
endmodule
