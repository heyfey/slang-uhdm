module top(output logic o);
  typedef enum logic [2:0] {RA, RB = 3'd5, RC} r_t;
  r_t [1:0] rv;
  assign rv = '0;
  always_comb begin
    if (rv[1] == RB) o = 1'b1; else o = 1'b0;
  end
endmodule
