// pass 789 grid V: v03 in a generate-if, onto a variable of the block
module m #(parameter bit P = 1) (output logic [31:0] o);
  function automatic int f(bit [63:0] a);
    int nn; nn = 0; nn += ((a[1] != 0) ? 1 : 0); return nn;
  endfunction
  if (P) begin : g
    logic [31:0] w;
    assign w = f(6);
    assign o = w;
  end
endmodule
