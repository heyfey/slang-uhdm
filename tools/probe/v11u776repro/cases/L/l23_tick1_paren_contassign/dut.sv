module top(input logic [7:0] a, output logic [7:0] z);
  function automatic logic [7:0] f (logic [7:0] x, logic [7:0] y = '1); return x ^ y; endfunction
  assign z = (f(a));
endmodule
