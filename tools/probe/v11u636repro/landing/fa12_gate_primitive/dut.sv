module top(input logic a, input logic b, output logic y);
  function automatic logic inv(input logic v);
    return ~v;
  endfunction
  and g(y, inv(a), b);
endmodule
