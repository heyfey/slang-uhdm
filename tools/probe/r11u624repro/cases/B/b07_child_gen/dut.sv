package p;
  typedef struct packed { logic [7:0] a; logic [3:0][7:0] w; logic [7:0] b; } s_t;
  parameter s_t P = '{a: '0, w: '0, b: 8'h3};
endpackage
module kid import p::*; (output logic [3:0] o);
  assign o = {P.b[1:0], P.w[0][1:0]} ^ 4'h5;
endmodule
module top (output logic [7:0] o);
  for (genvar k = 0; k < 2; k++) begin : g
    kid u(.o(o[k*4 +: 4]));
  end
endmodule
