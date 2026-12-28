// task 848 grid A: kind func, escaped name \int
module top(input logic i, output logic o);
  function automatic logic \int (logic a);
    return ~a;
  endfunction
  assign o = \int (i);
endmodule
