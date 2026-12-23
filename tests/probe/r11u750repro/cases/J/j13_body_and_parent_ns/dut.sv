module ch (input logic a, output logic o, output logic q);
  logic fe;
  if (1) begin : g1
    logic fe;
    assign fe = ~a;
    assign o = fe;
  end
  assign fe = a;
  assign q = fe;
endmodule
module top (input logic a, output logic o, output logic p, output logic q);
  logic fe;
  ch u (.a(a), .o(o), .q(q));
  assign fe = a;
  assign p = fe;
endmodule
