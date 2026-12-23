// § foldPreScanStop779
module dut #(parameter logic [7:0] P = 8'h3C, parameter logic [7:0] Q = 8'hA5) (output logic [7:0] o);
  assign o = P[0 +: 4] & Q[0 +: 4];
endmodule
