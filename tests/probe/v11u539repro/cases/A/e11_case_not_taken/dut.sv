// an unmodelled case on the formal: no arm stores
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 8;
    case (d)
      5: t = 1;
      6: t = 2;
    endcase
    return t;
  endfunction
  assign y = f(1);
endmodule
