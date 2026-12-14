package pe;
  typedef struct packed { logic [7:0] a; logic [15:0] b; logic [3:0] c; logic [7:0] d; logic [5:0] e; } s_t;
  localparam logic [3:0] HI = 4'h9;
  localparam s_t P0 = '{a: {4'h1, 4'h2}, b: 16'({8'hAB, 4'hC}), c: 4'h3, d: {2{4'h5}}, e: 6'({2'b10, 2'b01})};
  localparam s_t P1 = '{a: {HI, 4'h2}, b: 16'({HI, HI}), c: 4'({2'b01, 1'b1}), d: {{2'b01, 2'b10}, 4'hF}, e: 6'(3'd5)};
  localparam s_t P2 = '{a: {4'h1, 4'h2}, b: 16'({8'hAB, 4'hC}), c: 4'h3, d: 8'h00, e: 6'd0};
  localparam s_t P3 = '{a: {4'h7, 4'h7}, b: 16'({8'h01, 4'h2}), c: 4'h0, d: 8'h00, e: 6'd0};
  function automatic logic [7:0] fa(s_t s);
    return s.a;
  endfunction
  function automatic s_t same(s_t s);
    return s;
  endfunction
endpackage
module r1 import pe::*; (output logic [15:0] o [4]);
  assign o[0] = {8'd0, P0.a};
  assign o[1] = P0.b;
  assign o[2] = {8'd0, fa(P2)};
  localparam s_t Q = same(P1);
  assign o[3] = Q.b;
endmodule
module r2 #(parameter pe::s_t T [2] = '{pe::P1, pe::P0}) (output logic [15:0] o);
  assign o = T[1].b;
endmodule
module r3 (output logic [15:0] o);
  assign o = pe::P1.b ^ {8'd0, pe::P1.d};
endmodule
module top (output logic [15:0] x [4], output logic [15:0] y, z);
  r1 u1 (.o(x));
  r2 u2 (.o(y));
  r3 u3 (.o(z));
endmodule
