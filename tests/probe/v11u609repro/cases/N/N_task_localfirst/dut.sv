module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic t;
    logic [2:0] e;
    input logic x;
    e[0] = x;
    q = e;
  endtask
  initial t(d[0]);
  assign o = q;
endmodule
