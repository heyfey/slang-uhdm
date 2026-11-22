module m #(parameter bit P = 1'b0 <-> 1'b1)(output logic y);
  assign y = P;
endmodule
module top(output logic y);
  m u(.y(y));
endmodule
