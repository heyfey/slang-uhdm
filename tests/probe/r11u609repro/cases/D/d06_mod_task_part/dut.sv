module dut(input logic [7:0] a, output logic [7:0] o);
  task automatic t(input logic [7:0] x, output logic [7:0] y);
    logic [7:0] val;
    val[3:0] = x[3:0];
    val[7:4] = x[7:4];
    y = val;
  endtask
  always_comb t(a, o);
endmodule
