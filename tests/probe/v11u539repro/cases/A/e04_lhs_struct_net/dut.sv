// a packed-struct net target
module dut (output [15:0] y);
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  s_t v;
  function logic [7:0] f(input [7:0] d);
    return 8'd9;
  endfunction
  assign v = f(1);
  assign y = v;
endmodule
