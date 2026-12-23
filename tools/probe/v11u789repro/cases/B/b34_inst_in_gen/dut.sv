// verifier 789 grid B (generate-scope call fold sizing): a module instantiated in a generate-for holding the fold
module sub #(parameter int K = 0) (output logic [31:0] o [1]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  if (1) begin : g
    assign o[0] = f(K);
  end
endmodule
module m(output logic [31:0] o [2]);
  for (genvar i = 0; i < 2; i++) begin : u
    sub #(.K(i)) s (.o(o[i:i]));
  end
endmodule
