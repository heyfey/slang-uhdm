module dut #(parameter int N = 4) (input logic [N-1:0][3:0] a, output logic [N-1:0][3:0] o);
  if (1) begin : g
    typedef logic [N-1:0][3:0] t_t;
    function automatic t_t f(t_t x, integer s);
      return x;
    endfunction
    always_comb begin : p
      o = f(a, 2);
    end
  end
endmodule
