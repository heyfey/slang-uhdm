package p;
  function automatic logic f(input logic a, input logic b);
    if (a) return b;
    else return 1'b0;
  endfunction
endpackage
module dut (input logic a, input logic b, output logic o);
  assign o = p::f(a, b);
endmodule
