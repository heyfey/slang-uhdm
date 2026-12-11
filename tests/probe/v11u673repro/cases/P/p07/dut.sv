class C;
  function int m();
    if (type(int) == type(bit [31:0])) return 1;
    case (type(byte))
      type(byte): return 2;
      default: return 3;
    endcase
  endfunction
endclass
module top(output int r);
  initial begin
    C c = new;
    r = c.m();
  end
endmodule
