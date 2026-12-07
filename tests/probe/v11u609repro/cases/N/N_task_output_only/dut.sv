module dut(input logic [7:0] d, output logic [2:0] o);
  logic [2:0] q;
  task automatic t;
    output logic y;
    logic [2:0] e;
    e[0] = 1'b1;
    y = 1'b0;
    q = e;
  endtask
  logic yy; initial t(yy);
  assign o = q;
endmodule
