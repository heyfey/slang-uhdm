module top(output logic [31:0] o);
  typedef int w_t;
  function automatic int fw(int f);
    return f + 15;
  endfunction
  localparam w_t P = fw(1);
  assign o = P;
endmodule
