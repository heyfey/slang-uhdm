// pass 789 grid G: g06 with an 8-bit net
module m(output logic [7:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    wire [7:0] w;
    assign w = f(i);
    assign o[i] = w;
  end
endmodule
