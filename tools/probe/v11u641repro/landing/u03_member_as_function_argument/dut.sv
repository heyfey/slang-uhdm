interface bif #(parameter type T = int) ();
  T u;
endinterface
module c (bif inp, output logic o);
  function automatic logic par(input int v);
    return ^v;
  endfunction
  assign o = par(inp.u);
endmodule
module dut (output logic o);
  bif b ();
  c u (.inp(b), .o(o));
endmodule
