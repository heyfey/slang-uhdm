module dut (input logic [7:0] x, output logic [8:0] y);
  function automatic logic [7:0] add(logic [7:0] a, logic [7:0] b = 8'd3);
    return a + b;
  endfunction
  assign y = {add(x), 1'b0};
endmodule
