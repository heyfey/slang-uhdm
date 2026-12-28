// task 848 grid A: kind hier, escaped name \$10
module sub(input logic a, output logic b);
  logic \$10 ;
  assign \$10 = a;
  assign b = \$10 ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\$10 ;
endmodule
