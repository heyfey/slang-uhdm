module top(input logic [1:0] a, output logic y);
  if (1) begin : g
    time m [4];
    assign y = ^m[a];
  end
endmodule
