typedef struct packed { logic [8:0] a; logic [8:0] b; } s_t;
module c #(parameter s_t P = '0)
  (output logic [17:0] w);
  assign w = P;
endmodule
module m #(parameter bit [1:0][8:0] P = {9'h0AA, 9'h155})
  (output logic [17:0] w);
  c #(.P(P)) k (.w(w));
endmodule
module top(output logic [17:0] w);
  m u (.w(w));
endmodule
