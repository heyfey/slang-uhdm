// a $unit:: parameter as an assignment-pattern replication count and key
parameter int K = 2;
module dut(input logic [3:0] a, output logic [3:0] z [2], output logic [3:0] y [3]);
  always_comb begin
    z = '{$unit::K{a}};
    y = '{$unit::K: a, default: '0};
  end
endmodule
