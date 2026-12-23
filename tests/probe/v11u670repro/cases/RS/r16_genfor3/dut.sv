module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  for (genvar g = 0; g < 3; g++) begin : gb
    logic [3:0] t;
    assign t = {2{c}}[g + 3 -: 4];
  end
  assign o = gb[1].t;
endmodule
