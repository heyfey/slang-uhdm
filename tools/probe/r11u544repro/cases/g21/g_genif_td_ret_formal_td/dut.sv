module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    typedef logic [7:0] t_t;
    function automatic logic [7:0] f(t_t x, integer s);
      return x + s;
    endfunction
    always_comb begin : p
      o = f(a, 2);
    end
  end
endmodule
