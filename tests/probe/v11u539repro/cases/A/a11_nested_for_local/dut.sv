// nested for: inner writes a local, outer copies it into the return variable
module dut (output [15:0] y);
  function logic [15:0] f(input [7:0] d);
    logic [15:0] acc;
    acc = 16'd0;
    for (int i = 0; i < 3; i++)
      for (int j = 0; j < 2; j++) acc = acc + 16'd1;
    f = acc;
  endfunction
  assign y = f(1);
endmodule
