// pass 789 grid G: g01's function onto a variable declared in a generate-if
module m #(parameter bit P = 1) (output logic [31:0] o);
  function automatic int f(int a);
    return a + 1;
  endfunction
  if (P) begin : g
    logic [31:0] w;
    assign w = f(6);
    assign o = w;
  end
endmodule
