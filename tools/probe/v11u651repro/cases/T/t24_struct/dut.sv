module top(output logic [31:0] o);
  typedef struct packed {logic [3:0] a; logic [3:0] b;} s_t;
  function automatic s_t fw(s_t f);
    return s_t'(f);
  endfunction
  localparam s_t P = fw(s_t'(1));
  assign o = P;
endmodule
