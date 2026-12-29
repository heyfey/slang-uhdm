interface ifc;
  logic [7:0] mem [7:0];
endinterface

module top(input logic clk, input logic [2:0] addr, input logic [7:0] data, output logic [7:0] q);
  for (genvar i = 0; i < 1; i = i + 1) begin : g
    ifc ifs[1:0] ();
  end
  always_ff @(posedge clk)
    g[0].ifs[1].mem[addr] <= data;
endmodule
