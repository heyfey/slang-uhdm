module ch #(parameter int D = 4) (input logic a, output logic o);
  if (D == 0) begin : g0
    assign o = a;
  end else begin : g1
    logic fe;
    always_ff @(posedge a) fe <= ~fe;
    assign o = fe;
  end
endmodule
module top (input logic a, output logic o, output logic p);
  logic fe;
  ch u (.a(a), .o(o));
  assign fe = a;
  assign p = fe;
endmodule
