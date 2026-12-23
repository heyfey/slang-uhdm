module top(output logic [31:0] o);
  typedef int unsigned w_t;
  function automatic int unsigned fw(int unsigned f);
    return f + 15;
  endfunction
  localparam w_t P = fw(1);
  assign o = P;
endmodule
