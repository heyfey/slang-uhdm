module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task t;
    input logic x;
    logic [2:0] e;
    e[0] = x;
    q = e;
  endtask
  initial t(d[0]);
  assign o = q;
endmodule
