module top(output logic [31:0] o);
  function automatic int f(int a, int b = 3);
    return a + b;
  endfunction
  if (1) begin : g
    logic [31:0] x;
    assign x = f(2);
  end
  assign o = g.x;
endmodule
