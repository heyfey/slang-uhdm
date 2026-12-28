module top (input logic [7:0] a, output logic [7:0] y);
  function automatic logic [7:0] f(logic [7:0] x); return x; endfunction
  assign y = f((4'bx == 4'b1) + 1);
endmodule
