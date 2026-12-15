module ch (input logic a, output logic o);
  if (1) begin : g1
    logic fe;
    assign fe = {a, a};
    assign o = fe;
  end
endmodule
module top (input logic a, output logic o, output logic p);
  logic fe;
  ch u (.a(a), .o(o));
  assign fe = a;
  assign p = fe;
endmodule
