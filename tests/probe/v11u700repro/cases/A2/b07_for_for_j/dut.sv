module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] q [2][2]);
  for (genvar k = 0; k < 2; k++) begin : lp
    localparam int S = k + 1;
    for (genvar j = 0; j < 2; j++) begin : lq
      localparam int R = j + 2;
      function automatic logic [W-1:0] h(logic [W-1:0] x);
        return x + j;
      endfunction
      assign q[k][j] = h(i);
    end
  end
endmodule
