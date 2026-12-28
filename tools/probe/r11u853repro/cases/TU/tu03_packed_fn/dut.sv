module top;
  typedef union tagged packed { logic [3:0] a; logic [7:0] b; } u;
  function automatic int f();
    u p = tagged a 4'd4;
    return p matches tagged a ? 1 : 2;
  endfunction
  localparam int Q = f();
endmodule
