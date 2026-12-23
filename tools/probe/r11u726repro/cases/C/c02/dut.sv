module m #(parameter bit [2:0] P = 3'b101)
  (output logic [1:0] o);
  localparam L = P[0] + P[1] + P[2];
  assign o = L;
endmodule
module top(output logic [1:0] o);
  m u (.o(o));
endmodule
