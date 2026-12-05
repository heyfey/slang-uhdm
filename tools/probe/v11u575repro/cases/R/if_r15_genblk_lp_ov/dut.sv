module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  if (1) begin : gb
    localparam int Q = f(2);
    logic [Q:0] o;
  end
endmodule
module top;
  m #(.N(4)) u();
endmodule
