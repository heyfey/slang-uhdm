module top(input logic signed [7:0] a, output logic signed [7:0] y);
  function automatic logic signed [7:0] f(logic signed [7:0] x);
    localparam logic signed [7:0] NEG = -8'sd5;
    localparam byte B = 8'sd3;
    logic signed [7:0] r;
    r = x + NEG + B;
    return r;
  endfunction
  assign y = f(a);
endmodule
