module m #(parameter bit [1:0][2:0] P = {3'b011, 3'b101})
  (output logic [1:0][2:0] r);
  assign r[0] = P[0];
endmodule
module top(output logic [1:0][2:0] r);
  m u (.r(r));
endmodule
