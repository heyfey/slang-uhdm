module top #(parameter int DEPTH = 10, parameter int unsigned U = 5, parameter P = 7) (
  input  logic [15:0] a,
  input  logic signed [7:0] s,
  output logic [15:0] y0, y1, y2,
  output logic [$clog2(DEPTH)-1:0] idx
);
  function automatic int width(input int n);
    return $clog2(n) + 1;
  endfunction
  localparam int AW = width($clog2(DEPTH));
  logic [AW-1:0] ptr;
  assign ptr = AW'(a);
  assign idx = $clog2(DEPTH)'(a >> $clog2(U));
  assign y0 = a >> U;
  assign y1 = 16'(int'(s) >>> 2);
  assign y2 = 16'(signed'(a[7:0])) >>> P;
endmodule
