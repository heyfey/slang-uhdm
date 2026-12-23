module top(output logic [7:0] g [0:2]);
  for (genvar i = 0; i < 3; i++) begin : gl
    logic [7:0] t [0:1];
    assign t = '{default: 8'h70};
    assign g[i] = t[1];
  end
endmodule
