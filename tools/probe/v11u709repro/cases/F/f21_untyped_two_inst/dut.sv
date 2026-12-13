package pk;
  function automatic int unsigned f(input int unsigned n);
    if (n > 1) return n;
    return 32'd1;
  endfunction
endpackage
module leaf #(parameter int unsigned N = 0, parameter P = pk::f(N)) (output logic [31:0] s);
  assign s = P;
endmodule
module dut (output logic [31:0] s0, s1);
  leaf u0 (.s(s0));
  leaf #(.N(5)) u1 (.s(s1));
endmodule
