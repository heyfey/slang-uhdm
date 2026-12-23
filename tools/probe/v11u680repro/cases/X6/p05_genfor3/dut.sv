module top(output logic [7:0] g [0:2]);
  for (genvar i = 0; i < 3; i++) begin : gl
    logic [1:0][3:0] gv = '{default: 4'h6};
    assign g[i] = gv;
  end
endmodule
