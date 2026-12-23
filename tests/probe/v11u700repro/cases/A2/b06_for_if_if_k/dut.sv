module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] q [3]);
  for (genvar k = 0; k < 3; k++) begin : lp
    localparam int S = k + 1;
    if (W > 4) begin : b
      localparam int T = S + 2;
      if (T > 0) begin : c
        function automatic logic [W-1:0] h(logic [W-1:0] x);
          return x + k;
        endfunction
        assign q[k] = h(i);
      end
    end
  end
endmodule
