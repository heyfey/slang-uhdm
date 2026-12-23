// unmodelled case refines a local the return reads
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 2;
    case (t)
      2: t = 7;
      default: t = 1;
    endcase
    return t;
  endfunction
  assign y = f(1);
endmodule
