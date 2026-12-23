module top(input logic [3:0] a, output logic [3:0] y);
  function logic [3:0] f(input logic [3:0] x);
    localparam logic [3:0] K = 4'b1010;
    f = x ^ K;
  endfunction
  assign y = f(a);
endmodule
