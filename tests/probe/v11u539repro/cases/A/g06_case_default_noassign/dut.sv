// case whose default arm assigns nothing
module dut (output [31:0] y);
  function int f(input int x);
    int t;
    t = 0;
    case (x)
      3: t = 5;
      default: ;
    endcase
    return t;
  endfunction
  assign y = f(3);
endmodule
