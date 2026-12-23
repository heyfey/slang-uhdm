// loop function called from a parameter and from a cont assign
module dut (output [7:0] y, output [7:0] z);
  function logic [7:0] f(input [7:0] d);
    f = 8'd0;
    for (int i = 0; i < 3; i++) f = f + 8'd2;
  endfunction
  localparam logic [7:0] P = f(1);
  assign y = P;
  assign z = f(2);
endmodule
