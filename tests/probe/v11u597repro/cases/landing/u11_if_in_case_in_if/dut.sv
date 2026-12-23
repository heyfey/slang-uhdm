module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c) begin
      int lvl1;
      lvl1 = a;
      case (a)
        1: if (c) begin int lvl3; lvl3 = lvl1; f = lvl3; end
        default: f = lvl1;
      endcase
    end
  endfunction
  assign o = f(c, a);
endmodule
