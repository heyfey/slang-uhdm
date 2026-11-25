// an if on the formal refines a local; a return reads it
module dut (output [7:0] y);
  function automatic [7:0] f(input [3:0] n);
    logic [7:0] r;
    r = 8'd1;
    if (n > 4'd2) r = 8'd7;
    return r;
  endfunction
  assign y = f(4'd3);
endmodule
