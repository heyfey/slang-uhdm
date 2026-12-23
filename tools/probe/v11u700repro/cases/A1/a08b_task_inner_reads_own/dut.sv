module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (W > 4) begin : g
    localparam int N = W / 4;
    if (N > 1) begin : inner
      localparam int K = N * 2;
      task automatic t(input logic [W-1:0] x, output logic [W-1:0] y);
        y = x + K;
      endtask
      always_comb t(i, o);
    end
  end
endmodule
