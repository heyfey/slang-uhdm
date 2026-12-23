module ch #(parameter int D = 4) (input logic a, output logic o);
  if (D == 0) begin : g0
    assign o = a;
  end else begin : g1
    logic fe;
    assign fe = ~a;
    assign o = fe;
  end
endmodule
module sib (input logic a, output logic p);
  logic fe;
  assign fe = a;
  assign p = fe;
endmodule
module top (input logic a, output logic o, output logic p);
  ch u (.a(a), .o(o));
  sib s (.a(a), .p(p));
endmodule
