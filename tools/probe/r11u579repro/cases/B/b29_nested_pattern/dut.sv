module dut (output logic [3:0] o, output logic [3:0] q);
  localparam logic [1:0][3:0] P = '{'{1'b1, 1'b0, 1'b1, 1'b0}, '{1'b0, 1'b1, 1'b1, 1'b0}};
  localparam logic [1:0][3:0] R = '{4'd9, '{1'b0, 1'b1, 1'b1, 1'b1}};
  assign o = P[1];
  assign q = R[1];
endmodule
