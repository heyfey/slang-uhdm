module dut(input logic [7:0] a, input logic [7:0] b, output logic [7:0] y);
  typedef struct packed { logic [7:0] h; logic [7:0] l; } s_t;
  s_t s;
  assign s = {a, b};
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  assign y = f(1) ^ s.l;
endmodule
