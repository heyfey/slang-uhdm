// verifier 789 grid B (generate-scope call fold sizing): logic [3:0] return onto a block net of 8 bits
module m(output logic [31:0] o [2]);
  function automatic logic [3:0] f(int a);
    return a + 1;
  endfunction
  for (genvar i = 0; i < 2; i++) begin : g
    wire [7:0] w;
    assign w = f(i);
  end
endmodule
