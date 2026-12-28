// task 848 grid A: kind func, escaped name \$10
module top(input logic i, output logic o);
  function automatic logic \$10 (logic a);
    return ~a;
  endfunction
  assign o = \$10 (i);
endmodule
