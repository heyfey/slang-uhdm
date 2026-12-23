module top(input logic [7:0] a, output logic [7:0] y);
  task automatic t(input logic [7:0] x, output logic [7:0] z);
    localparam int A = 4;
    z = A'(x);
  endtask
  always_comb t(a, y);
endmodule
