module top(input logic [7:0] x, input logic [3:0] z, output logic [7:0] q);
  function automatic logic [3:0] f(logic [3:0] v); return v; endfunction
  for (genvar j = 0; j < 2; j++) begin : g
    assign q[j*4 +: 4] = 4'(f(z));
  end
endmodule
