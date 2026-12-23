module top(input logic [3:0] a, output logic [3:0] z);
  function automatic logic [3:0] f(logic [3:0] x, logic [3:0] y = 4'd2); return x ^ y; endfunction
  assign z = f(a);
endmodule
