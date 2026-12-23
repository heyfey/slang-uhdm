module m #(parameter int N = 3) ();
  function automatic int f(int x);
    int r;
    if (N > 2) r = 5;
    else r = 7;
    return r;
  endfunction
  localparam int Q = f(2);
  logic [Q:0] o;
endmodule
module top;
  for (genvar g = 0; g < 2; g++) begin : gl
    m #(.N(g * 4)) u();
  end
endmodule
