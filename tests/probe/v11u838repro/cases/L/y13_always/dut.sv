module top(output logic [31:0] o);
  localparam [7:0] p = 5;
  always_comb o = p;
endmodule
