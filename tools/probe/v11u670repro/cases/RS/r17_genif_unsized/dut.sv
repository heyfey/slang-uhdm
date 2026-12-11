module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  if (1) begin : gi
    assign o = {2{'hA}}[5:2];
  end
endmodule
