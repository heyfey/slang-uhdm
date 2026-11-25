// packed struct return
module dut (output [31:0] y);
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  function s_t f(input [7:0] d);
    return 8'd9;
  endfunction
  assign y = f(1);
endmodule
