// longint return
module dut (output [31:0] y);
  function longint f(input [7:0] d);
    return 8'd5;
  endfunction
  assign y = f(1);
endmodule
