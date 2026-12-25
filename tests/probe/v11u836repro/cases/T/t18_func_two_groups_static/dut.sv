module top(input logic a, output logic y);
  (* k1 *) (* k2 = 2 *) function logic f(input logic x);
    return ~x;
  endfunction
  assign y = f(a);
endmodule
