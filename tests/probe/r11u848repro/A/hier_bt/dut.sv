// task 848 grid A: kind hier, escaped name \`x
module sub(input logic a, output logic b);
  logic \`x ;
  assign \`x = a;
  assign b = \`x ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\`x ;
endmodule
