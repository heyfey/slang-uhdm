module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x, integer s);
      return x + s;
    endfunction
    always_comb begin : p
      o = f(a, 2);
    end
  end
endmodule
