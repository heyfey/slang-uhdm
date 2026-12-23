module top(input logic [3:0] a, output logic [3:0] y);
  task automatic t;
    localparam int A = 3;
    y = a + A;
  endtask
  always_comb t;
endmodule
