package w_pkg;
  function automatic int clog2(int n);
    int r;
    r = 0;
    while ((1 << r) < n) r++;
    return r;
  endfunction
  function automatic int size_width(int max_bytes);
    int w;
    w = clog2(max_bytes - 1);
    if (max_bytes > 8) begin
      return clog2(max_bytes + 1);
    end
    return (w > 0) ? w : 1;
  endfunction
  function automatic int twice(int v);
    return clog2(v * 2);
  endfunction
  localparam int SW = size_width(16);
  localparam int TW = twice(5);
endpackage
module m import w_pkg::*; #(parameter int MAX = 64) (
  input  logic [size_width(MAX)-1:0] a,
  output logic [twice(MAX)-1:0]      y
);
  localparam int W = size_width(MAX);
  logic [W-1:0] q;
  assign q = a;
  assign y = q;
endmodule
module top (input logic [6:0] a, output logic [6:0] y, output logic [3:0] z);
  m #(.MAX(64)) u_m (.a, .y);
  assign z = w_pkg::SW[3:0] ^ w_pkg::TW[3:0];
endmodule
