// v848 grid K (kinds x texts parseName still threw on): kind func, escaped name \a[\b]
module top(input logic i, output logic o);
  function automatic logic \a[\b] (logic a);
    return ~a;
  endfunction
  assign o = \a[\b] (i);
endmodule
