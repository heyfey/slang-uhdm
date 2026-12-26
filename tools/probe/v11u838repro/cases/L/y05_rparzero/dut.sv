module top(output logic [31:0] o);
  localparam int Z = 0;
  localparam [Z:Z] p = 1;
  assign o = p;
endmodule
