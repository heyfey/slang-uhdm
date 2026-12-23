module c(output logic [31:0] r); assign r = 32'h12345678; endmodule
module top(output logic [15:0] o);
  localparam HALF = 16;
  c u (.r());
  assign o = u.r[HALF+:HALF];
endmodule
