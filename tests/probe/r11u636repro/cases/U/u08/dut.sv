parameter int unsigned Q = 5;
parameter int unsigned P = Q + 1;
module dut(output logic [25:0] o);
  assign o = P;
endmodule
