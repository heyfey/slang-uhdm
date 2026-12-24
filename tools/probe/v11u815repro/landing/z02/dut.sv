module cell_m #(parameter logic [3:0] A = 4'd4, parameter W = 3'd5) (output logic [7:0] o, output logic [7:0] q);
  localparam B = A + 1;
  localparam N = ~W;
  localparam S = W + W;
  assign o = B;
  assign q = N ^ S;
endmodule
module mid_m (output logic [7:0] o0, o1, q0, q1);
  cell_m c0 (o0, q0);
  cell_m c1 (o1, q1);
  defparam c1.W = 6;
endmodule
module y02 (output logic [7:0] a0, a1, b0, b1, c0, c1, d0, d1);
  mid_m m0 (a0, a1, b0, b1);
  mid_m m1 (c0, c1, d0, d1);
  defparam m1.c0.A = 6;
  defparam m0.c0.W = 3'd2;
endmodule
