module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  for (genvar j = 0; j < 2; j++) begin : g
    localparam int N = W / 4;
    function automatic logic [W-1:0] f(logic [W-1:0] x);
      logic [W-1:0] r;
      r = N;
      r[W-1] = x[N-1];
      return r;
    endfunction
    if (j == 0) begin : h
      assign o = f(i);
    end
  end
endmodule
