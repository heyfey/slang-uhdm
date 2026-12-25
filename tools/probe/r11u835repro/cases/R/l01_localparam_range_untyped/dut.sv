module top(output logic signed [31:0] o);
  localparam [10:0] p = 1 << 5;
  assign o = p;
endmodule
