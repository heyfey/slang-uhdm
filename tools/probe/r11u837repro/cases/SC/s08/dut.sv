module top(input logic [3:0] x, output logic [31:0] o, output logic [3:0] w);
  for (genvar i = 0; i < 3; i++) begin : g
    assign o[i] = $onehot(4'b0100);
  end
  if (1) begin : h
    assign o[31:4] = $rtoi(21.37);
  end
  assign w = x;
endmodule
