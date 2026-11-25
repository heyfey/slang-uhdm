// case with no default: the matching label refines a local
module dut (output [31:0] y);
  function int f(input int x);
    int t;
    t = 0;
    case (x)
      1: t = 2;
      3: t = 5;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
