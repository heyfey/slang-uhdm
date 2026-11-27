// v11u550 I/ia17_proc_param_base
module dut(input logic [3:0] a, output logic [15:0] w);
  localparam logic [7:0] P = 8'h21;
  always_comb begin
    w = '0;
    w[P[0 +: 2]*4 +: 4] = a;
    w[P[4 +: 2]] = a[0];
  end
endmodule
