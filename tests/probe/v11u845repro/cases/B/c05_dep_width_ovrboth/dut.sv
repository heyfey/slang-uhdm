module sub #(parameter int W = 8, parameter logic [W-1:0] p = 0) (output logic [31:0] n);
  assign n = $bits(p);
endmodule

module top(output logic [31:0] n);
  sub #(.W(16), .p(16'h5)) u0(.n(n));
endmodule
