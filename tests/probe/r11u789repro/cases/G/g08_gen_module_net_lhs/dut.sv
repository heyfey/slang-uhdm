// pass 789 grid G: g01 onto a module output port (a named target outside the block: bound, keeps its 32)
module m(output logic [31:0] o);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 1; i++) begin : g
    assign o = f(i);
  end
endmodule
