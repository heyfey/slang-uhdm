module ch #(parameter int D = 4) (input logic a, output logic o);
  if (D == 0) begin : g0
    assign o = a;
  end else begin : g1
    logic fe;
    assign fe = ~a;
    assign o = fe;
  end
endmodule
module top (input logic a, output logic o, output logic p);
  logic [3:0] fe;
  ch u (.a(a), .o(o));
  assign fe = {4{a}};
  assign p = fe[0];
endmodule
