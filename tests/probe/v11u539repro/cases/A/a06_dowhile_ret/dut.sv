// do-while writes the return variable
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    int i;
    i = 0;
    f = 8'd1;
    do begin f = f + 8'd2; i = i + 1; end while (i < 3);
  endfunction
  assign y = f(1);
endmodule
