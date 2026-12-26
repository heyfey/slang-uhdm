module top(output logic [31:0] o);
  localparam int Q = 4;
  localparam [7:0] p = Q + 1;
  assign o = p;
endmodule
