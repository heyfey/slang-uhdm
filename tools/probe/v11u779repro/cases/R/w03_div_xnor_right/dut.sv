// § divisorFirst779v
module sub #(parameter R = 4'b0110, parameter Q = 4'b1111)(input a, output [3:0] o);
  assign o = Q[0] / (R[1] ~^ R[0]);
endmodule
module top(input a, output [3:0] o);
  sub uP(.a(a), .o(o));
endmodule
