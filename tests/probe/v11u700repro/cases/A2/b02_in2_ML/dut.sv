module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  localparam int ML = W / 2;
  if (W > 4) begin : g
    localparam int N = W / 4;
    if (N > 1) begin : inner
      localparam int K = N * 2;
      if (K > 1) begin : in2
        function automatic logic [W-1:0] h(logic [W-1:0] x);
          return x + ML;
        endfunction
        assign o = h(i);
      end
    end
  end
endmodule
