module top(input logic [3:0] a, output logic [3:0] y);
  function automatic logic [3:0] f(logic [3:0] x);
    localparam logic [3:0] K = 4'd5;
    return x + K;
  endfunction
  assign y = f(a);
endmodule
