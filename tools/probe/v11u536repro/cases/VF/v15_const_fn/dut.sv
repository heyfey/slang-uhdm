module top(output logic [7:0] y);
  function automatic int f(int x);
    localparam int K = 3;
    int r;
    r = x * K;
    return r;
  endfunction
  localparam int P = f(2);
  assign y = P;
endmodule
