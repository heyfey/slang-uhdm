module top(output logic [7:0] o);
  enum logic [3:0] {RM[3]} [1:0] rv;
  assign rv = '0;
  assign o = rv;
endmodule
