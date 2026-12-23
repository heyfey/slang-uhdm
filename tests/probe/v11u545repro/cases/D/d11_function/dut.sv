module top (output logic [7:0] o);
  localparam logic [7:0] D = 8'h77;
  typedef logic [7:0] a_t [2];
  function automatic a_t f();
    a_t r;
    r = '{default: D};
    return r;
  endfunction
  logic [7:0] arr [2];
  always_comb arr = f();
  assign o = arr[0];
endmodule
