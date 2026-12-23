module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] q [3]);
  if (W > 4) begin : g
    localparam int N = W / 4;
    for (genvar k = 0; k < 3; k++) begin : lp
      localparam int S = k + 1;
      function automatic logic [W-1:0] h(logic [W-1:0] x);
        return x + N;
      endfunction
      assign q[k] = h(i);
    end
  end
endmodule
