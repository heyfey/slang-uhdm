`define SIG(NAME_, EXPR_) \
    logic fcov_``NAME_; \
    assign fcov_``NAME_ = EXPR_;
module dut (input logic a, input logic b, output logic o);
  `SIG(x, a & b)
`ifdef NEVER
`endif
  logic z;
  assign z = a | b;
  assign o = z;
endmodule
