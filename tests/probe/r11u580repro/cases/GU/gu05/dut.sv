// § genIfUnitParamBindTop580 — top-level if-else over two $unit params: both bind
parameter int unsigned P = 4;
parameter int unsigned Q = 4;
module top(output logic [3:0] o);
  if (P == Q) begin : a
    assign o = 0;
  end else begin : b
    assign o = 1;
  end
endmodule
