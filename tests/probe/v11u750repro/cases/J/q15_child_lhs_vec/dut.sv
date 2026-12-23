module ch #(parameter int D = 4) (input logic a, output logic o);
  if (D == 0) begin : g0
    assign o = a;
  end else begin : g1
    logic [1:0] fe;
    assign fe[0] = ~a;
    assign fe[1] = a;
    assign o = fe[0];
  end
endmodule
module top (input logic a, output logic o, output logic p);
  logic [1:0] fe;
  ch u (.a(a), .o(o));
  assign fe = {a,a};
  assign p = fe[0];
endmodule
