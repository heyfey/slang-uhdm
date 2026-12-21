package pk;
  typedef logic [19:0][7:0] t_t;
  parameter t_t D = {160'h1e35ecba467fd1b12e958152c04fa43878a8daed};
endpackage
module c import pk::*; #(
  parameter t_t P = D
) (output logic o);
  assign o = 1'b0;
endmodule
module m import pk::*; #(
  parameter t_t R = D
) (output logic o);
  if (1) begin : g
    c #(.P(R)) u(.o(o));
  end
endmodule
module top import pk::*; #(
  parameter t_t Q = D
) (output logic o);
  m #(.R(Q)) um(.o(o));
endmodule
