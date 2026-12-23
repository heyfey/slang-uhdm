// v11u550 I/ia06_contassign_param
module dut(input logic [3:0] a, output logic [15:0] w);
  localparam logic [7:0] P = 8'h21;
  assign w[P[0 +: 2]*4 +: 4] = a;
  assign w[P[4 +: 2]] = a[0];
endmodule
