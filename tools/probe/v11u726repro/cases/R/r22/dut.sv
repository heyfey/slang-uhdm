typedef struct packed { logic [8:0] a; logic [8:0] b; } s_t;
module c #(parameter s_t P = '0)
  (output logic [17:0] w);
  assign w = P;
endmodule
module m #(parameter bit [1:0][2:0][2:0] P = {{3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000}})
  (output logic [17:0] w);
  c #(.P(P)) k (.w(w));
endmodule
module top(output logic [17:0] w);
  m u (.w(w));
endmodule
