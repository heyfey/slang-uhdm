// v848 grid K (kinds x texts parseName still threw on): kind func, escaped name \\
module top(input logic i, output logic o);
  function automatic logic \\ (logic a);
    return ~a;
  endfunction
  assign o = \\ (i);
endmodule
