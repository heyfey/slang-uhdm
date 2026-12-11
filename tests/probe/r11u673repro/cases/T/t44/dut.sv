module sub #(parameter type T = logic [11:0]) (output logic b);
  initial if (type(T) != type(logic [11:0])) $stop;
endmodule
module top(output logic b1, b2);
  sub #(.T(int)) u1(b1);
  sub u2(b2);
endmodule
