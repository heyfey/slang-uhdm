module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    r = 0;
    for (int i = 0; i < N; i++) r = r + x;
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
