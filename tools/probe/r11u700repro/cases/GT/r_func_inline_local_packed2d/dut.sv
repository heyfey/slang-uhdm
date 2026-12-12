module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    localparam int N = W / 4;
    typedef logic [N-1:0][1:0] t_t;
    function automatic t_t f(t_t x);
      logic [N-1:0][1:0] r;
      r = x;
      return r;
    endfunction
    assign o[N*2-1:0] = f(i[N*2-1:0]);
  end
endmodule
