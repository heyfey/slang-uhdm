module top #(parameter type T = logic [3:0], parameter T P = 10/0) (output logic [3:0] o);
  assign o = P;
endmodule
