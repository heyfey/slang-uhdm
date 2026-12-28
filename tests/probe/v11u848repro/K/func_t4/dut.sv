// v848 grid K (kinds x texts parseName still threw on): kind func, escaped name \a#(=)
module top(input logic i, output logic o);
  function automatic logic \a#(=) (logic a);
    return ~a;
  endfunction
  assign o = \a#(=) (i);
endmodule
