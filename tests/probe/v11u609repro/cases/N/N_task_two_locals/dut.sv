module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic t;
    input logic x;
    logic [2:0] e;
    logic [2:0] g;
    e[0] = x;
    g[1] = x;
    q = e ^ g;
  endtask
  initial t(d[0]);
  assign o = q;
endmodule
