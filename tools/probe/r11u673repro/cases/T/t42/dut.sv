module top #(parameter type T = logic [11:0]) (output logic b);
  assign b = type(T) == type(int);
endmodule
