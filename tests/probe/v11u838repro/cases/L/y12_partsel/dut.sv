module top(output logic [31:0] o);
  localparam [7:0] p = 8'h5a;
  assign o = p[3:0];
endmodule
