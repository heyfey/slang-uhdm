module dut #(parameter int W = 4,
  parameter type bundle_t = struct packed { logic [7:0] hdr; logic [W-1:0] d; })
  (input logic [23:0] f, output logic o);
  bundle_t b;
  assign b = f;
  assign o = b.d[1];
endmodule
module top(input logic [23:0] f, output logic o);
  dut u(.f(f), .o(o));
endmodule
