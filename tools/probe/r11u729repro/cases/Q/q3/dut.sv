module dut #(
  parameter int unsigned P [1:0][0:1] = '{default: 32'd5}
) (input logic i, output logic [31:0] o);
  assign o = P[i][1];
endmodule
