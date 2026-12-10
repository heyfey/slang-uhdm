module top(output logic [7:0] o);
  localparam enum logic [7:0] {M0 = 8'h3c, M1} LP = M1;
  assign o = LP;
endmodule
