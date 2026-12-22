// verifier 789 grid B (generate-scope call fold sizing): a block net of 16 bits without declaration assignment
module m(output logic [31:0] o [2]);
  function automatic int f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    wire [15:0] w;
    assign w = f(i);
  end
endmodule
