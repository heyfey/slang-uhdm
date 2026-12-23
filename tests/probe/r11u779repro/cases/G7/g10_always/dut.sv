module sub #(parameter R = 4'b0)(input a, output logic o);
  always_comb o = a ^ a ^ R[0];
endmodule
module top(input a, output o);
  sub uP(.a(a), .o(o));
endmodule
