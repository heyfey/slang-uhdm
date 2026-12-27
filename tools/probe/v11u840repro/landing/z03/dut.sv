module sub #(parameter int W = 2, parameter logic [W-1:0] INIT = '0) (
  input  logic [W-1:0] d,
  output logic [W-1:0] q
);
  assign q = d ^ INIT;
endmodule
module top (
  input  logic [3:0] a [2],
  input  logic [5:0] b,
  output logic [3:0] q [2],
  output logic [5:0] r
);
  for (genvar i = 0; i < 2; i++) begin : g
    sub #(.W($bits(a[i])), .INIT($bits(a[i])'(i + 1))) u (.d($bits(a[i])'(b)), .q(q[i]));
  end
  function automatic logic [5:0] f(input logic [5:0] x);
    for (int j = 0; j < 2; j++) x = x + $bits(b)'(j);
    return x;
  endfunction
  assign r = f(b);
endmodule
