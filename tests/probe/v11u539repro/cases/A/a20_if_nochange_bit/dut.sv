// unmodelled if, arm not taken, bit return
module dut (output [7:0] y);
  function bit [7:0] f(input [7:0] d);
    bit [7:0] t;
    t = 8'd3;
    if (t == 8'd4) t = 8'd9;
    return t;
  endfunction
  assign y = f(1);
endmodule
