// generate-scope fold of a function whose loop refines a local
module dut (output [31:0] y);
  function int f(input int d);
    int t;
    t = 1;
    for (int i = 0; i < 3; i++) t = t * 2;
    return t;
  endfunction
  for (genvar k = 0; k < 1; k++) begin : g
    assign y = f(1);
  end
endmodule
