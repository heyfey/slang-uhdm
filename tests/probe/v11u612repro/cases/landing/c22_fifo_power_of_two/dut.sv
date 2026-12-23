module dut #(parameter int DEPTH = 16) (output logic o);
  localparam bit PWR2 = ((DEPTH & (DEPTH - 1)) === 0);
  localparam int AW = $clog2(DEPTH);
  logic [AW-1:0] ptr;
  assign ptr = '0;
  assign o = PWR2 & ~ptr[0];
endmodule
