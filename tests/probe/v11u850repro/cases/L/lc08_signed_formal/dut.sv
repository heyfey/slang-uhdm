module top (input logic [7:0] a, output logic [7:0] y);
  function automatic logic signed [7:0] f(logic signed [7:0] x); return x; endfunction
  assign y = f(1 - 4);
endmodule
