module dut (input logic [7:0] a, output logic [7:0] o);
  if (1) begin : g
    function automatic logic [7:0] f(logic [7:0] x);
      return x + 3;
    endfunction
  end
  assign o = g.f(a);
endmodule
