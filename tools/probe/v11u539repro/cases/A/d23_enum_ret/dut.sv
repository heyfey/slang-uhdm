// enum return
module dut (output [31:0] y);
  typedef enum logic [7:0] { A = 8'd1, B = 8'd9 } e_t;
  function e_t f(input [7:0] d);
    return B;
  endfunction
  assign y = f(1);
endmodule
