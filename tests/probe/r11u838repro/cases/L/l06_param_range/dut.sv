module top(output logic [31:0] o);
  parameter [10:0] p = 1 << 5;
  assign o = p;
endmodule
