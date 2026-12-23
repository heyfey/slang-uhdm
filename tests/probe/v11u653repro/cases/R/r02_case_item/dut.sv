module top(output logic [1:0] o);
  enum logic [2:0] {RA, RB = 3'd5, RC} [1:0] rv;
  assign rv = '0;
  always_comb begin
    case (rv[0])
      RA: o = 2'd0;
      RB, RC: o = 2'd1;
      default: o = 2'd2;
    endcase
  end
endmodule
