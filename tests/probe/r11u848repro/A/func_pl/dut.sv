// task 848 grid A: kind func, escaped name \abc
module top(input logic i, output logic o);
  function automatic logic \abc (logic a);
    return ~a;
  endfunction
  assign o = \abc (i);
endmodule
