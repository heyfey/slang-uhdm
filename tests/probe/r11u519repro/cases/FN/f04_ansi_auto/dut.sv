module top #(parameter W = 8) (input logic [W-1:0] a, output logic [W-1:0] o);
  function automatic logic [W-1:0] f(input logic [W-1:0] x);
    f = 0;
    f = f | x;
  endfunction
  assign o = f(a);
endmodule
