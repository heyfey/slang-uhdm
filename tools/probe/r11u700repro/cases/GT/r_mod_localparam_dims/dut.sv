module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  localparam int unsigned D = $clog2(W);
  if (1) begin : g
    localparam int N = W / 4;
    typedef logic [N-1:0][D-1:0] t_t;
    function automatic t_t f(t_t x);
      return x;
    endfunction
    assign o[N*D-1:0] = f(i[N*D-1:0]);
  end
endmodule
