module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  localparam int D = W / 2;
  if (1) begin : g
    localparam int N = W / 4;
    function automatic logic [W-1:0] f(logic [W-1:0] x);
      logic [W-1:0] r;
      r = '0;
      for (int k = 0; k < N; k++) r[k] = x[k];
      return r;
    endfunction
    assign o = f(i);
  end
endmodule
