// a $unit:: net read
wire [3:0] un;
module dut(input logic [3:0] a, output logic [3:0] z);
  assign z = a & $unit::un;
endmodule
