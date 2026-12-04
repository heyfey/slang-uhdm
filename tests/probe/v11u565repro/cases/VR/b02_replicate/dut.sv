// a $unit:: parameter as a replication count in an assignment
parameter int K = 2;
module dut(input logic [3:0] a, output logic [7:0] z);
  assign z = {$unit::K{a}};
endmodule
