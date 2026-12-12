module top #(parameter int W = 8) (input logic [W-1:0] i, output logic [W-1:0] o);
  if (1) begin : g
    localparam int N = W / 4;
    typedef logic [N-1:0][1:0] t_t;
    logic [3:0][N-1:0][1:0] m;
    function automatic t_t f(t_t x);
      return x;
    endfunction
    always_comb begin
      m[0] = f(m[1]);
      m[1] = i[N*2-1:0];
    end
    assign o[N*2-1:0] = m[0];
  end
endmodule
