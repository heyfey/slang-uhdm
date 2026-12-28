module sub #(parameter integer N = 2, localparam integer NB = N == 1 ? 0 : $clog2(N)-1) (output logic [NB:0] o);
  assign o = '0;
endmodule

module top(output logic [1:0] o);
  sub #(.N(4)) u(.o(o));
endmodule
