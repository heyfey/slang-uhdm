// forever with break refines a local
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 0;
    forever begin
      t = t + 1;
      if (t == 3) break;
    end
    return t;
  endfunction
  assign y = f(1);
endmodule
