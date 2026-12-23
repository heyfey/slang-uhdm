// localparam function constant call
module top(output logic [7:0] y);
  function automatic int f(input int n);
    return n * 2;
  endfunction
  localparam int P = f(3);
  assign y = P[7:0];
endmodule
