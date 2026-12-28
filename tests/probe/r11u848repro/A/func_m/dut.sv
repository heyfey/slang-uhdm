// task 848 grid A: kind func, escaped name \-x
module top(input logic i, output logic o);
  function automatic logic \-x (logic a);
    return ~a;
  endfunction
  assign o = \-x (i);
endmodule
