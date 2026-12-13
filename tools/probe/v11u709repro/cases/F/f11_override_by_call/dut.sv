package pk;
  function automatic int f(input int n);
    return 32'd13;
  endfunction
endpackage
module leaf #(parameter int P = 0) (output logic [31:0] s);
  assign s = P;
endmodule
module dut (output logic [31:0] s);
  leaf #(.P(pk::f(1))) u (.s(s));
endmodule
