module top;
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  initial begin
    rv[0] = RB;
    rv[1] = RC;
  end
endmodule
