module top(output logic [7:0] o);
  logic [7:0] r [0:3];
  assign r = '{4{8'h60}};
  assign o = r[3];
endmodule
