module ch (input logic a, output logic o);
  if (1) begin : g1
    if (1) begin : g2
      logic fe;
      assign fe = ~a;
      assign o = fe;
    end
  end
endmodule
module top (input logic a, output logic o, output logic p);
  logic fe;
  ch u (.a(a), .o(o));
  assign fe = a;
  assign p = fe;
endmodule
