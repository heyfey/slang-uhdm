module top(output int r);
  function automatic int f();
    case (type(int))
      type(logic [31:0]): return 1;
      type(int): return 2;
      default: return 0;
    endcase
  endfunction
  function automatic int g();
    if (type(int) === type(int)) return 1;
    return 0;
  endfunction
  initial r = f() + g();
endmodule
