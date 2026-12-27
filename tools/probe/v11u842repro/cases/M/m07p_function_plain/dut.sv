`define LD localparam int X = 1; localparam int I = 2;
module top(output logic [7:0] o);
  function automatic int f(input int a);
    localparam int J0 = 0;
    localparam int X = 1; localparam int I = 2;
    localparam int J = 3;
    return a + J0 + X + I + J;
  endfunction
  assign o = 8'(f(1));
endmodule
