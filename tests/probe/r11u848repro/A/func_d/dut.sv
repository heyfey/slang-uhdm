// task 848 grid A: kind func, escaped name \9num
module top(input logic i, output logic o);
  function automatic logic \9num (logic a);
    return ~a;
  endfunction
  assign o = \9num (i);
endmodule
