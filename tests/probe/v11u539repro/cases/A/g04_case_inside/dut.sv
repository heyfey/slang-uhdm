// case inside with a range label
module dut (output [31:0] y);
  function int f(input int x);
    int t;
    t = 0;
    case (x) inside
      [2:5]: t = 4;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
