module dut(output logic [2:0] o);
  logic [2:0] q;
  task automatic t;
    input logic x;
    logic [2:0] e;
    e[0] = x;
    q = e;
  endtask
  initial t(1'b1);
  assign o = q;
endmodule
