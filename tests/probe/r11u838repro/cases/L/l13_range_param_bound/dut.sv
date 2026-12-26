module top(output logic [31:0] o);
  localparam W = 11;
  localparam [W-1:0] p = 1 << 5;
  assign o = p;
endmodule
