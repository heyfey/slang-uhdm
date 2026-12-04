// a $unit:: variable read
logic [5:0] uv;
module dut(input logic [5:0] a, output logic [5:0] z);
  assign z = a ^ $unit::uv;
endmodule
