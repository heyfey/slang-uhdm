module top #(parameter int P = 1) (input int a, output int z);
  function automatic int f(int x, int y = 4'd2); return x * y; endfunction
  if (P == 1) begin : g
    assign z = (f(a));
  end else begin : h
    assign z = a;
  end
endmodule
