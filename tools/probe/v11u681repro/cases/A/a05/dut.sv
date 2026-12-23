module ch #(parameter int T [2] = '{1, 2})(output int o);
  function automatic int F(input int a [2]);
    F = 0;
    if (a[1] > a[0]) F = a[1] - a[0];
  endfunction
  localparam int P = F(T);
  assign o = P;
endmodule
module top(output int o0, output int o1);
  if (1) begin : g
    ch c0(.o(o0));
    ch #(.T('{9, 4})) c1(.o(o1));
  end
endmodule
