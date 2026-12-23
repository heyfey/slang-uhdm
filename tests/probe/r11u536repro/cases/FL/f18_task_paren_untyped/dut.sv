module top(input logic [3:0] a, output logic [3:0] y);
  task automatic t(input logic [3:0] x, output logic [3:0] z);
    localparam A = 3;
    logic [A-1:0] u;
    u = x[A-1:0];
    z = x + u;
  endtask
  always_comb t(a, y);
endmodule
