// a $unit:: localparam read
localparam logic [3:0] LK = 4'hA;
module dut(input logic [3:0] a, output logic [3:0] z);
  assign z = a ^ $unit::LK;
endmodule
