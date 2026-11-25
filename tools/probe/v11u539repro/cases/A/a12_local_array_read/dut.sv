// local array filled in a loop, element read after
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    logic [7:0] arr [0:3];
    for (int i = 0; i < 4; i++) arr[i] = i * 3;
    return arr[2];
  endfunction
  assign y = f(1);
endmodule
