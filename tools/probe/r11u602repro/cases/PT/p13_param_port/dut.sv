module top #(parameter bit [1:-1] P = 3'b101)(output logic o);
  assign o = P[0];
endmodule
