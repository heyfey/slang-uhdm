module child #(parameter type T = logic [3:0], parameter T P = 10/0) (output logic [7:0] o);
  assign o = P;
endmodule
module top(output logic [7:0] o);
  child #(.T(logic [7:0])) u(.o(o));
endmodule
