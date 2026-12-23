// casez wildcard label refines a local
module dut (output [31:0] y);
  function int f(input [3:0] x);
    int t;
    t = 0;
    casez (x)
      4'b1???: t = 7;
    endcase
    return t;
  endfunction
  assign y = f(4'b1010);
endmodule
