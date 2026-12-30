module top (output logic [31:0] o);
  typedef enum int {FIVE = -559038736} five_t;
  function automatic five_t gimme();
    return FIVE;
  endfunction
  localparam five_t P = gimme();
  assign o = 32'd0;
endmodule
