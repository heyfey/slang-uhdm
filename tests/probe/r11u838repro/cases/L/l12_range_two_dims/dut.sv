module top(output logic [31:0] o);
  localparam [1:0][4:0] p = 1 << 5;
  assign o = p;
endmodule
