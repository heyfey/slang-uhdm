module top(input logic [3:0] a, output logic [3:0] y);
  task automatic t(input logic [3:0] x, output logic [3:0] z);
    localparam int A = 3;
    localparam int B = 1;
    z = x + A + B;
  endtask
  always_comb t(a, y);
endmodule
