module top(output logic [31:0] o);
  localparam [10:0] p = 1 << 5;
  always_comb o = p;
endmodule
