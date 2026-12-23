// Control: a module-level plain target written from a generate block.
module dut(input logic [7:0] x, output logic [3:0] y);
  if (1) begin : g
    assign y = 4'(x[5:2]);
  end
endmodule
