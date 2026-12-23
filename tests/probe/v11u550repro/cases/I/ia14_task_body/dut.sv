// v11u550 I/ia14_task_body
module dut(input logic [7:0] s, output logic [7:0] o);
  task automatic t(input logic [7:0] x, output logic [7:0] r);
    r = '0;
    r[x[2 +: 3]] = 1'b1;
  endtask
  always_comb t(s, o);
endmodule
