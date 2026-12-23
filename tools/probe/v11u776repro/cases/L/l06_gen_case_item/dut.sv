module top(input int a, output int z);
  function automatic int f (int x, int y = 3); return x + y; endfunction
  localparam int S = 4;
  case (S)
    (f(1)): begin : g assign z = a; end
    default: begin : h assign z = 0; end
  endcase
endmodule
