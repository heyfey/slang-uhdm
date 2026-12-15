module ch (input logic a, output logic o);
  logic fe;
  assign fe = ~a;
  assign o = fe;
endmodule
module top (input logic a, output logic o, output logic p);
  logic fe;
  ch u (.a(a), .o(o));
  assign fe = a;
  assign p = fe;
endmodule
