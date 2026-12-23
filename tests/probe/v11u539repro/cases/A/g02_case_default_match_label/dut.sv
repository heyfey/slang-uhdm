// case with an assigning default where a label matches
module dut (output [31:0] y);
  function int f(input int x);
    int t;
    t = 0;
    case (x)
      3: t = 5;
      default: t = 9;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
