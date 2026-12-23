module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam int A = 3;
    localparam int B = 4;
    return x + A + B;
  endfunction
  assign y = f(a);
endmodule
