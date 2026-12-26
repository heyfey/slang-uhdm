module top(output logic [31:0] o);
  localparam W = 11;
  localparam [10:0] p = W * 2;
  assign o = p;
endmodule
