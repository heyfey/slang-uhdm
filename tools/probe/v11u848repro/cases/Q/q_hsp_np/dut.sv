// v848 grid Q: control of q_hsp, the same reference written without white space
module sub(input logic a, output logic b);
  logic \abc ;
  assign \abc = a;
  assign b = \abc ;
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\abc ;
endmodule
