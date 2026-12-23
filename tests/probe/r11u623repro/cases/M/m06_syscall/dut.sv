module top(input logic [15:0] a_i, input logic [3:0] b_i, output logic [3:0] o [2][2]);
  function automatic logic [3:0] f(input logic [3:0] x); return x; endfunction
  for (genvar g = 0; g < 2; g++) begin : gg
    logic [3:0] m [2];
    assign m = '{$unsigned(a_i[g*4 +: 4]), b_i};
    assign o[g] = m;
  end
endmodule
