module top(input logic [1:0] a, output logic y);
  if (1) begin : g
    byte m [3:0];
    assign y = ^m[a];
  end
endmodule
