module top(input logic [3:0] a, output logic [31:0] y);
  function automatic int unsigned f(logic [3:0] x);
    localparam int unsigned U = 32'd10;
    localparam bit signed [3:0] S = -4'sd2;
    int unsigned r;
    r = x + U + S;
    return r;
  endfunction
  assign y = f(a);
endmodule
