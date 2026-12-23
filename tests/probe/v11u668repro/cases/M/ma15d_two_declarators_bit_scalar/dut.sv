module top(input logic [1:0] a, output logic y);
  if (1) begin : g
    bit m [4], n [2];
    assign y = ^m[a];
  end
endmodule
