module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  localparam int Q = $bits(logic [f(2):0]);
  logic [Q:0] o;
endmodule
module top;
  m #(.N(4)) u();
endmodule
