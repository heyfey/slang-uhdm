module top(output logic [31:0] o);
  localparam int Z = 0;
  localparam [Z+0:0] p = 1;
  assign o = p;
endmodule
