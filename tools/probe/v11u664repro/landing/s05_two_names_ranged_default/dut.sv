module top(input logic a, output logic [31:0] o);
  function automatic int f(input signed b, c, input signed [3:0] d, input signed e = 1);
    return b + c + d + e;
  endfunction
  assign o = f(a, a, 4'd3);
endmodule
