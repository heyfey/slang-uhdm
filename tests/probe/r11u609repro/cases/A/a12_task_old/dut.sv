module dut(input logic [7:0] d, output logic [2:0] o);
  task automatic t;
    input logic [7:0] v;
    output logic [2:0] r;
    logic [2:0] e;
    e[0] = v[1];
    r = e;
  endtask
  always_comb t(d, o);
endmodule
