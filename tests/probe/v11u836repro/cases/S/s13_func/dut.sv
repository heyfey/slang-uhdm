module top(input logic a, output logic y);
  (* k = "v" *) function automatic logic f(input logic x);
    return ~x;
  endfunction
  assign y = f(a);
endmodule
