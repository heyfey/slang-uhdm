module ch #(parameter int D = 4) (input logic a, output logic o);
  if (D == 0) begin : g0
    assign o = a;
  end else begin : g1
    logic fe;
    assign fe = ~a;
    assign o = fe;
  end
endmodule
module mid (input logic a, output logic o);
  ch u (.a(a), .o(o));
endmodule
module top (input logic a, output logic o, output logic p);
  logic fe;
  mid um (.a(a), .o(o));
  assign fe = a;
  assign p = fe;
endmodule
