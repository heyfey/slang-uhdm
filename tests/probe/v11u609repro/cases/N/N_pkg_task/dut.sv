package p;
  logic [2:0] q;
  task automatic t;
    input logic x;
    logic [2:0] e;
    e[0] = x;
    q = e;
  endtask
endpackage
module dut(input logic [7:0] d, output logic [2:0] o);
  import p::*;
  initial begin t(d[0]); o = q; end
endmodule
