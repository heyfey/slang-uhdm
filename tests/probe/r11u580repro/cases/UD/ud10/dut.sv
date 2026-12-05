// § unitPortDimBind580 — a $unit-sized function argument (io_decl parent: not covered by the law)
localparam int W = 3;
module top(input logic a, output logic p);
  function automatic logic f(input logic v [W]);
    return v[0];
  endfunction
  logic y [W];
  assign y = '{a, a, a};
  assign p = f(y);
endmodule
