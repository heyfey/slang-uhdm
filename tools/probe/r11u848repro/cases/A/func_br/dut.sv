// task 848 grid A: kind func, escaped name \a[0]
module top(input logic i, output logic o);
  function automatic logic \a[0] (logic a);
    return ~a;
  endfunction
  assign o = \a[0] (i);
endmodule
