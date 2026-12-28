// task 848 grid B: place hiermid, name \9num
module leaf(input logic a, output logic b);
  logic w;
  assign w = a;
  assign b = w;
endmodule
module sub(input logic a, output logic b);
  leaf \9num (.a(a), .b(b));
endmodule
module top(input logic i, output logic o, output logic o2);
  sub u (.a(i), .b(o));
  assign o2 = u.\9num .w;
endmodule
