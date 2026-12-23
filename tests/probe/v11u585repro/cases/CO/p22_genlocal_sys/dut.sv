module top(input logic [7:0] x, output logic [3:0] q);
  if (1) begin : g
    wire [3:0] t;
    assign t = 4'($unsigned(x[7:4]));
  end
  assign q = g.t;
endmodule
