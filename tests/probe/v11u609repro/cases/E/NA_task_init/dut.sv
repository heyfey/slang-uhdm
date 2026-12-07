module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic t;
    input logic x;
    logic [2:0] e = 3'b0;
    e[0] = x;
    q = e;
  endtask
  initial t(d[0]);
  assign o = q;
endmodule
