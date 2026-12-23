// case with an assigning default inside a for loop
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd0;
    for (int i = 0; i < 3; i++)
      case (i)
        0: f = 8'd4;
        default: f = f + 8'd1;
      endcase
  endfunction
  assign y = f(1);
endmodule
