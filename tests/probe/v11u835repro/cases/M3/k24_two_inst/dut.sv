module sub #(parameter W = 4)(output logic [W-1:0] out);
  int value = 20;
  assign out = value;
endmodule
module top(output logic [3:0] o1, output logic [7:0] o2);
  sub u1(.out(o1));
  sub #(8) u2(.out(o2));
endmodule
