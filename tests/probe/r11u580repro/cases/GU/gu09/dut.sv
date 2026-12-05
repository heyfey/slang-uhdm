// § genIfUnitParamBindTop580 — two top-level if-else: both bind
parameter int unsigned P = 4;
module top(output logic [3:0] o, output logic [3:0] o2);
  if (P == 0) begin : a
    assign o = 0;
  end else begin : b
    assign o = 1;
  end
  if (P != 0) begin : c
    assign o2 = 0;
  end else begin : d
    assign o2 = 1;
  end
endmodule
