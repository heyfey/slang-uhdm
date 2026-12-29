module sub;
  logic [7:0] mem [7:0];
endmodule

module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  sub u[1:0] ();
  always_ff @(posedge clk)
    u[0].mem[addr] <= data;
endmodule
