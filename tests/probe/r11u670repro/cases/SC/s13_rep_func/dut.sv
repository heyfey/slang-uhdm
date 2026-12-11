module top(input logic [7:0] c, output logic [3:0] e);
  function automatic logic [3:0] f(logic [7:0] x);
    return {2{x}}[11:8];
  endfunction
  assign e = f(c);
endmodule
