module top(input logic [3:0] c, input logic [1:0] k, input logic [2:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(input logic [3:0] v);
    return {2{v}}[5:2];
  endfunction
  assign o = f(c);
endmodule
