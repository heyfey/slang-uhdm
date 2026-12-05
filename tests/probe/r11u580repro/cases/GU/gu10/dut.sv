// § genIfUnitParamBindTop580 — control, a module parameter: never bound
module top #(parameter int unsigned P = 4) (output logic [3:0] o);
  if (P == 0) begin : a
    assign o = 0;
  end else begin : b
    assign o = 1;
  end
endmodule
