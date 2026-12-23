module top(input logic [3:0] a, output logic [3:0] y);
  task automatic t(input logic [3:0] x, output logic [3:0] z);
    localparam int W = 3;
    z = x + 4'(W'(1));
  endtask
  always_comb t(a, y);
endmodule
