module dut(input logic [7:0] x, output logic [7:0] id);
  task t;
    input [7:0] a;
    output signed [7:0] b;
    b = a;
  endtask
  always_comb t(x, id);
endmodule
