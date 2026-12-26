module top(output logic [31:0] o);
  localparam [1:0][3:0] p = 8'h21;
  assign o = p;
endmodule
