module child #(parameter type T = logic [3:0], parameter T P = 10/0) (output logic [3:0] o);
  assign o = P;
endmodule
module top(output logic [3:0] o);
  child u(.o(o));
endmodule
